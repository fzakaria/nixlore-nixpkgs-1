From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Tue, 19 Mar 2024 09:17:47 +0000
Message-ID: <295432.rc1529995784@nixpkgs.nixlore.dev>
In-Reply-To: <295432@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1529995784
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    $out/bin/dita --version
> +    runHook postInstallCheck
> +  '';
> +
> +  meta = {
> +    homepage = "https://dita-ot.org";
> +    changelog = "https://www.dita-ot.org/dev/release-notes/#v${version}"
> +    description = "The open-source publishing engine for content authored in the Darwin Information Typing Architecture.";

```suggestion
    description = "The open-source publishing engine for content authored in the Darwin Information Typing Architecture";
```

Per [manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-description).
