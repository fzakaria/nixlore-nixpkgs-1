From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: `nix-shell doc` doesn't work (only `nix develop .#nixpkgs-manual.shell` works) and the `redirects` complains `doc/build-helpers/fixed-point-arguments.chapter.md`
Date: Sat, 07 Dec 2024 20:38:28 +0000
Message-ID: <362850.c2525304098@nixpkgs.nixlore.dev>
In-Reply-To: <362850@nixpkgs.nixlore.dev>
References: <362850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362850#issuecomment-2525304098
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting, I had this issue during development but it was resolved before merger; looks like some edge case was missed. I'm looking into this
