From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ism7mqtt: init at 0.0.17
Date: Sat, 09 Aug 2025 09:29:55 +0000
Message-ID: <398331.rc2264631574@nixpkgs.nixlore.dev>
In-Reply-To: <398331.patch.4d2c9f9992c7@nixpkgs.nixlore.dev>
References: <398331@nixpkgs.nixlore.dev> <398331.patch.4d2c9f9992c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398331#discussion_r2264631574
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/ism7mqtt/package.nix b/pkgs/by-name/is/ism7mqtt/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +
> +  enableParallelBuilding = false;
> +
> +  meta = {
> +    homepage = "https://github.com/zivillian/ism7mqtt";
> +    description = "Get all statistics and values from your Wolf ISM7 and send them to an MQTT server without using the SmartSet cloud.";

```suggestion
    description = "Get all statistics and values from your Wolf ISM7 and send them to an MQTT server without using the SmartSet cloud";
```
Not end with a period (or any punctuation for that matter).
