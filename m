From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: init at 3.14.29
Date: Sun, 09 Mar 2025 13:56:40 +0000
Message-ID: <388384.rc1986330257@nixpkgs.nixlore.dev>
In-Reply-To: <388384.patch.353a322c9d22@nixpkgs.nixlore.dev>
References: <388384@nixpkgs.nixlore.dev> <388384.patch.353a322c9d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388384#discussion_r1986330257
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivpn-ui/package.nix b/pkgs/by-name/iv/ivpn-ui/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "UI interface for IVPN";
> +    mainProgram = "ivpn-ui";
> +    homepage = "https://www.ivpn.net";

```suggestion
    homepage = "https://www.ivpn.net";
    downloadPage = "https://github.com/ivpn/desktop-app";
    changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${version}";
```
