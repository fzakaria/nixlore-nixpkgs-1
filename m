From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Sat, 11 Jan 2025 17:05:07 +0000
Message-ID: <368177.c2585343040@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#issuecomment-2585343040
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried cherrypicking the treewide, but 1000+ conflicts made me instead resort to running the script again, it's going to take a while.

I adapted the script to only migrate the ones that now use `tag` on master. I also plan on comparing a full `nix-env ... --out-path ...` json from before and after the treewide to ensure no eval failures are introduced. Why CI doesn't tell us about those i don't know
