From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: switch to maintained fork, 3.26 -> 4.2.12
Date: Sat, 26 Apr 2025 19:33:48 +0000
Message-ID: <391097.c2832554560@nixpkgs.nixlore.dev>
In-Reply-To: <391097@nixpkgs.nixlore.dev>
References: <391097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391097#issuecomment-2832554560
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would this be considered a breaking change?

Technically yes (if there are breaking changes in the diff, like configuration file format update, functionality update).

I didn't notice that we are already within breaking change restriction. I am not against a revert, but since this is technically a leaf package, I wouldn't worry too much about it.
