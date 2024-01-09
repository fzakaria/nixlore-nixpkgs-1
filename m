From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuleap-cli: init at 1.0.0
Date: Tue, 09 Jan 2024 11:27:21 +0000
Message-ID: <279794.rc1445970796@nixpkgs.nixlore.dev>
In-Reply-To: <279794.rc1445945867@nixpkgs.nixlore.dev>
References: <279794@nixpkgs.nixlore.dev> <279794.rc1445945867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279794#discussion_r1445970796
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuleap-cli/package.nix b/pkgs/by-name/tu/tuleap-cli/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "-w"
> +  ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd tuleap-cli \
> +      --bash <($out/bin/tuleap-cli -s tuleap.example.com completion bash) \
> +      --fish <($out/bin/tuleap-cli  -s tuleap.example.com completion fish) \
> +      --zsh <($out/bin/tuleap-cli  -s tuleap.example.com completion zsh)

Thanks!
