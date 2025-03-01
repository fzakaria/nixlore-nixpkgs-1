From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns-cloudflare: init at 0.0.9
Date: Sat, 01 Mar 2025 20:22:08 +0000
Message-ID: <383034.rc1976485705@nixpkgs.nixlore.dev>
In-Reply-To: <383034.patch.a7dee58c3909@nixpkgs.nixlore.dev>
References: <383034@nixpkgs.nixlore.dev> <383034.patch.a7dee58c3909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383034#discussion_r1976485705
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19729,6 +19729,12 @@
>      github = "Reputable2772";
>      githubId = 153411261;
>    };
> +  ret2pop = {

Please, split your PR in two distinct commits:
- `maintainers: add ret2pop`
- `octodns-cloudflare: init`
