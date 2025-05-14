From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudprober: init at 1.14.0
Date: Wed, 14 May 2025 11:56:50 +0000
Message-ID: <406810.rc2088764653@nixpkgs.nixlore.dev>
In-Reply-To: <406810.patch.f62a8d4db894@nixpkgs.nixlore.dev>
References: <406810@nixpkgs.nixlore.dev> <406810.patch.f62a8d4db894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406810#discussion_r2088764653
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudprober/package.nix b/pkgs/by-name/cl/cloudprober/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +        "TestSaveProbesConfig"
> +        "TestRunProbeRealICMP"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  meta = with lib; {
> +    description = "Cloudprober is a monitoring software that makes it super-easy to monitor availability and performance of various components of your system.";

```suggestion
    description = "Monitor availability and performance of various components of your system";
```

Be short
