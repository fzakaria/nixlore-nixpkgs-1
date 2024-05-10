From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tinytuya: init at 0.1.51
Date: Fri, 10 May 2024 08:13:46 +0000
Message-ID: <310521.rc1596427448@nixpkgs.nixlore.dev>
In-Reply-To: <310521.patch.1497926a68bb@nixpkgs.nixlore.dev>
References: <310521@nixpkgs.nixlore.dev> <310521.patch.1497926a68bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310521#discussion_r1596427448
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinytuya/default.nix b/pkgs/development/python-modules/tinytuya/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    colorama
> +  ];
> +
> +  # Tests require real network resources
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python API for Tuya WiFi smart devices using a direct local area network (LAN) connection or the cloud (TuyaCloud API).";

```suggestion
    description = "Python API for Tuya WiFi smart devices using a direct local area network (LAN) connection or the cloud (TuyaCloud API)";
```

No period at the end please.
