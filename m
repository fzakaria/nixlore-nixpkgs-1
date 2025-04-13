From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] condense-json: init at 0.1.2
Date: Sun, 13 Apr 2025 12:03:53 +0000
Message-ID: <397599.rc2041109770@nixpkgs.nixlore.dev>
In-Reply-To: <397599.patch.d9a095f1ac7f@nixpkgs.nixlore.dev>
References: <397599@nixpkgs.nixlore.dev> <397599.patch.d9a095f1ac7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397599#discussion_r2041109770
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/condense-json/default.nix b/pkgs/development/python-modules/condense-json/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pythonImportsCheck = [ "condense_json" ];
> +
> +  meta = {
> +    description = "Python utility for condensing JSON into a more compact format";
> +    homepage = "https://github.com/simonw/condense-json";
> +    changelog = "https://github.com/simonw/condense-json/releases/tag/${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ];

New packages must have maintainers https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
