From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhost-cli: init at 1.18.1
Date: Tue, 28 May 2024 14:51:57 +0000
Message-ID: <315366.rc1617402377@nixpkgs.nixlore.dev>
In-Reply-To: <315366.patch.a5caaecfaef3@nixpkgs.nixlore.dev>
References: <315366@nixpkgs.nixlore.dev> <315366.patch.a5caaecfaef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315366#discussion_r1617402377
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nhost-cli/package.nix b/pkgs/by-name/nh/nhost-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/nhost
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI for Nhost";

```suggestion
    description = "A tool for setting up a local development environment for Nhost";
```
