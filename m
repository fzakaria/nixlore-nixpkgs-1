From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Fri, 31 Jul 2026 20:28:11 +0000
Message-ID: <349734.c5147165789@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-5147165789
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dwt I have a (mostly) working config which clones my repo from GitHub: https://github.com/Zocker1999NET/server/blob/a01a3f082a093c7f312775bfaec70750f1244446/nix/nixosModules/serverCommon.nix#L133-L149 (that I explicitly specify which config is only because my configurations are named by their full FQDN, `server1.example`, and not just by their hostname, `server1`)
