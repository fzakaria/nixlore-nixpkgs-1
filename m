From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camilladsp: init at 2.0.3
Date: Mon, 28 Oct 2024 22:30:41 +0000
Message-ID: <337272.rc1819853569@nixpkgs.nixlore.dev>
In-Reply-To: <337272.patch.18670f5b505d@nixpkgs.nixlore.dev>
References: <337272@nixpkgs.nixlore.dev> <337272.patch.18670f5b505d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337272#discussion_r1819853569
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camilladsp/package.nix b/pkgs/by-name/ca/camilladsp/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  '';
> +
> +  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
> +
> +  meta = {
> +    homepage = "https://henquist.github.io/";
> +    changelog = "https://henquist.github.io/";
> +    description = "A flexible cross-platform IIR and FIR engine for crossovers, room correction etc.";

```suggestion
    description = "Flexible cross-platform IIR and FIR engine for crossovers, room correction and more";
```
