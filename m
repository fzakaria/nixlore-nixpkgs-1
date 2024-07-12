From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepsource-cli: init at 0.8.6
Date: Fri, 12 Jul 2024 10:42:56 +0000
Message-ID: <324321.rc1675669091@nixpkgs.nixlore.dev>
In-Reply-To: <324321.patch.4b2edfab7b86@nixpkgs.nixlore.dev>
References: <324321@nixpkgs.nixlore.dev> <324321.patch.4b2edfab7b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324321#discussion_r1675669091
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepsource-cli/package.nix b/pkgs/by-name/de/deepsource-cli/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  excludedPackages = [
> +    # This test expects some content to be copied and written to and from /tmp directory
> +    "command/report/tests"
> +  ];
> +
> +  postInstall = ''

See https://github.com/NixOS/nixpkgs/issues/308283
