From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wrapper: pass trusted argv[0] to the privileged executable
Date: Thu, 01 Feb 2024 18:10:03 +0000
Message-ID: <285588.c1921924080@nixpkgs.nixlore.dev>
In-Reply-To: <285588@nixpkgs.nixlore.dev>
References: <285588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285588#issuecomment-1921924080
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems we're on the same track here (#285587), but I opted to merely constrain the length rather than set a fixed argv0 entirely. I'm not *against* this approach, and considered it myself, but I'm less confident it won't break anything. Perhaps we can get the more conservative approach merged first and backported, and follow up with this in nixos-unstable only?
