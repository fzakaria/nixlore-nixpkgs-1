From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extraPolicies` doesn't work on firefox-devedition-bin
Date: Mon, 14 Apr 2025 00:38:04 +0000
Message-ID: <265779.c2800219366@nixpkgs.nixlore.dev>
In-Reply-To: <265779@nixpkgs.nixlore.dev>
References: <265779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265779#issuecomment-2800219366
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, `firefox-bin` reads the policy from wrapped path, doesn't it? If so, we should change the file destination based on the version.
