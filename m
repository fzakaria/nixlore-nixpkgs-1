From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmrc-paye-tools: init at 24.1.24086.542
Date: Tue, 21 May 2024 08:39:20 +0000
Message-ID: <312536.rc1607892449@nixpkgs.nixlore.dev>
In-Reply-To: <312536.patch.318ff3ae107a@nixpkgs.nixlore.dev>
References: <312536@nixpkgs.nixlore.dev> <312536.patch.318ff3ae107a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312536#discussion_r1607892449
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmrc-paye-tools/package.nix b/pkgs/by-name/hm/hmrc-paye-tools/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  installerFHS = buildFHSEnv {
> +    name = "hmrc-paye-tools-installer-fhs";
> +    targetPkgs = pkgs: (with pkgs; [
> +      glibc
> +    ]);
> +    runScript = "${installer}/bin/payetools-rti-24.1.24086.542-linux";

```suggestion
    runScript = "${installer}/bin/payetools-rti-${version}-linux";
```
