From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brevo-python: init at 1.1.2; python3Packages.june-analytics-python: init at unstable-2022-07-26; python3Packages.livekit-protocol: init at 1.0.2; python3Packages.livekit-api: init at 1.0.2
Date: Sat, 26 Apr 2025 01:52:21 +0000
Message-ID: <400817.rc2061110658@nixpkgs.nixlore.dev>
In-Reply-To: <400817.patch.5ea7c0bd7cd3@nixpkgs.nixlore.dev>
References: <400817@nixpkgs.nixlore.dev> <400817.patch.5ea7c0bd7cd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400817#discussion_r2061110658
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/livekit-protocol/default.nix b/pkgs/development/python-modules/livekit-protocol/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  sourceRoot = "source/livekit-protocol";
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    protobuf
> +    types-protobuf
> +  ];

```suggestion
  dependencies = [ protobuf ];
```
