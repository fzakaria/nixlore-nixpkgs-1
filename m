From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-run: init at 0.0.2
Date: Tue, 12 Dec 2023 00:23:37 +0000
Message-ID: <273453.rc1423264115@nixpkgs.nixlore.dev>
In-Reply-To: <273453.patch.15a643171de0@nixpkgs.nixlore.dev>
References: <273453@nixpkgs.nixlore.dev> <273453.patch.15a643171de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273453#discussion_r1423264115
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-run/package.nix b/pkgs/by-name/xw/xwayland-run/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    python3
> +  ];
> +
> +  meta = with lib; {
> +    description = "A set of small utilities revolving around running Xwayland and various Wayland compositor headless.";

```suggestion
    description = "A set of small utilities revolving around running Xwayland and various Wayland compositor headless";
```

No ending dot.
