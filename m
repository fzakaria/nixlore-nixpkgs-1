From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Fri, 11 Apr 2025 03:19:25 +0000
Message-ID: <397604.c2795737671@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2795737671
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I think I misunderstood what this shell code is accomplishing. This is preserving the old behavior, unless the old values contained shell-escaping strings, e.g. `--add-flags='x\ y'`. I still worry that it could risk breaking a number of things, but I'm much less worried now. I do still wonder if it would be better to just add a different behaving option.
