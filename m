From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Mon, 18 Aug 2025 02:53:20 +0000
Message-ID: <416148.rc2281188386@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2281188386
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
> @@ -0,0 +1,248 @@
> [...]
> +  address = "100.90.128.0";
> +  pubKey = "this.is.the.public.key";
> +  newtId = "this.is.the.newt.id";
> +  secret = "1234567890";
> +
> +  dbFilePath = "/var/lib/pangolin/config/db/db.sqlite";
> +  # API key values to be inserted
> +  # prefixed so that order is preserved by the attrNames ordering :)

i can't even rn

Yeah, patching Pangolin it is.
