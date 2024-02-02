From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.3.0
Date: Fri, 02 Feb 2024 08:27:52 +0000
Message-ID: <285702.rc1475721904@nixpkgs.nixlore.dev>
In-Reply-To: <285702.patch.4f834f23e445@nixpkgs.nixlore.dev>
References: <285702@nixpkgs.nixlore.dev> <285702.patch.4f834f23e445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285702#discussion_r1475721904
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-zulip-bridge/package.nix b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    zulip
> +  ];
> +
> +  pythonImportsCheck = [ "matrixzulipbridge" ];
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "https://github.com/GearKite/MatrixZulipBridge";

```suggestion
    homepage = "https://github.com/GearKite/MatrixZulipBridge";
    changelog = "https://github.com/GearKite/MatrixZulipBridge/releases/tag/${src.rev}";
```
