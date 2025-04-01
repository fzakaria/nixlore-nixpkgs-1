From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocle: init at 0.8.0
Date: Tue, 01 Apr 2025 13:56:20 +0000
Message-ID: <395071.rc2022913222@nixpkgs.nixlore.dev>
In-Reply-To: <395071.patch.3086bb9365b4@nixpkgs.nixlore.dev>
References: <395071@nixpkgs.nixlore.dev> <395071.patch.3086bb9365b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395071#discussion_r2022913222
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "--skip=datasets::rpki::validator::tests::test_list_asn"
> +    "--skip=datasets::rpki::validator::tests::test_list_prefix"
> +    "--skip=datasets::rpki::validator::tests::test_validation"
> +  ];
> +
> +  meta = {
> +    description = "See through all BGP data with a monocle";
> +    homepage = "https://github.com/bgpkit/monocle";

```suggestion
    homepage = "https://github.com/bgpkit/monocle";
    changelog = "https://github.com/bgpkit/monocle/releases/tag/v${finalAttrs.version}";
```
