From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-over: init at 4.4.6
Date: Fri, 13 Jun 2025 22:58:39 +0000
Message-ID: <416443.rc2146244848@nixpkgs.nixlore.dev>
In-Reply-To: <416443.rc2145508470@nixpkgs.nixlore.dev>
References: <416443@nixpkgs.nixlore.dev> <416443.rc2145508470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416443#discussion_r2146244848
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf-over/package.nix b/pkgs/by-name/pd/pdf-over/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    longDescription = ''
> +      A simple, yet configurable eIDAS-compliant PDF-signing tool for the Austrian eGovernment platform
> +      supporting both FIDO2 L2 certified security tokens and smartphone-based
> +      signing for creating legally valid qualified signatures on PDFs
> +    '';
> +    homepage = "https://technology.a-sit.at/en/pdf-over/";
> +    license = lib.licenses.eupl12;
> +    maintainers = with lib.maintainers; [ tanja ];

@Tanja-4732 for reference, [manual] and example:
```suggestion
    mainProgram = "pdf-over";
    maintainers = with lib.maintainers; [ tanja ];
```

[manual]: https://nixos.org/manual/nixpkgs/unstable/#var-meta-mainProgram
