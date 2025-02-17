From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.jasmin: init at 2024.07.2
Date: Mon, 17 Feb 2025 08:13:38 +0000
Message-ID: <382064.rc1957786098@nixpkgs.nixlore.dev>
In-Reply-To: <382064@nixpkgs.nixlore.dev>
References: <382064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382064#discussion_r1957786098
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/jasmin-proofs/default.nix b/pkgs/development/coq-modules/jasmin-proofs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = [
> +    mathcomp-word
> +  ];
> +
> +  makeFlags = [ "-C" "proofs" ];
> +
> +  meta = with lib; {
> +    description = "Proofs for Jasmin compiler";

```suggestion
    description = "Jasmin language & verified compiler";
```

or something like that…
