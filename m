From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlsinfo: init at 0.1.41
Date: Sun, 20 Oct 2024 08:31:29 +0000
Message-ID: <349951.rc1807729046@nixpkgs.nixlore.dev>
In-Reply-To: <349951.patch.a7ad1c182b04@nixpkgs.nixlore.dev>
References: <349951@nixpkgs.nixlore.dev> <349951.patch.a7ad1c182b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349951#discussion_r1807729046
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlsinfo/package.nix b/pkgs/by-name/tl/tlsinfo/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/paepckehh/tlsinfo/releases/tag/v${version}";
> +    homepage = "https://paepcke.de/tlsinfo";
> +    description = "analyze and troubleshoot tls connections";

Opinionated change

```suggestion
    description = "Tool to analyze and troubleshoot TLS connections";
```
