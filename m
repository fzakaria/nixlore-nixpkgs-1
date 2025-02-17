From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisper-cpp: 1.7.2 -> 1.7.5
Date: Mon, 17 Feb 2025 07:02:17 +0000
Message-ID: <382394.c2662224627@nixpkgs.nixlore.dev>
In-Reply-To: <382394@nixpkgs.nixlore.dev>
References: <382394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382394#issuecomment-2662224627
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hughobrien yes, I did try to upgrade to 1.7.4
The issue seems to becaused by the dynamically loaded backends not being built properly.
I haven't found out why exactly, but they do not build.
Removing dynamic backend loading fixes the issue, but makes whisper enormously slower.
