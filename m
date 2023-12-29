From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mu-editor: init at 1.1.0-alpha.2
Date: Fri, 29 Dec 2023 15:04:34 +0000
Message-ID: <277443.rc1438293898@nixpkgs.nixlore.dev>
In-Reply-To: <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev> <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443#discussion_r1438293898
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mu/default.nix b/pkgs/applications/editors/mu/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      pyqt5 = super.pyqt5.override { withSerialPort = true; };
> +    };
> +  };
> +  python3Packages = python.pkgs;
> +in
> +

```suggestion
```
