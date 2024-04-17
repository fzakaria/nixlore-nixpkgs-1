From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: init at 7.2.5
Date: Wed, 17 Apr 2024 01:24:53 +0000
Message-ID: <302935.rc1568097046@nixpkgs.nixlore.dev>
In-Reply-To: <302935.patch.24d05b48033c@nixpkgs.nixlore.dev>
References: <302935@nixpkgs.nixlore.dev> <302935.patch.24d05b48033c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302935#discussion_r1568097046
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      --skipunit integration/failover # flaky and slow
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/valkey-io/valkey";
> +    description = "Valkey is a high-performance data structure server that primarily serves key/value workloads.";

nitpick
```suggestion
    description = "A high-performance data structure server that primarily serves key/value workloads";
```
