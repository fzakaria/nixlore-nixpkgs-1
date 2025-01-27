From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add-determinism: init at 0.5.0
Date: Mon, 27 Jan 2025 13:53:33 +0000
Message-ID: <376957.rc1930565584@nixpkgs.nixlore.dev>
In-Reply-To: <376957.patch.8d1ec7843c3e@nixpkgs.nixlore.dev>
References: <376957@nixpkgs.nixlore.dev> <376957.patch.8d1ec7843c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376957#discussion_r1930565584
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6822,6 +6822,13 @@
> [...]
>    };
> +  Emin017 = {
> +    name = "Emin017";
> +    email = "cchuqiming@gmail.com";
> +    github = "Emin017";
> +    githubId = 99674037;
> +    keys = [ { fingerprint = "7B17 D19B F710 AD98 6364  9EBD 98CA 96C2 A1FB 9A67"; } ];
> +  };

maintainer update should be placed in a separate commit
