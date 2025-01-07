From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Tue, 07 Jan 2025 09:40:03 +0000
Message-ID: <371075.rc1905174186@nixpkgs.nixlore.dev>
In-Reply-To: <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1905174186
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-server.md b/nixos/modules/services/networking/doh-server.md
> @@ -0,0 +1,64 @@
> [...]
> +  };
> +  # and other virtual hosts ...
> +};
> +
> +security.acme = {
> +  acceptTerms = true;
> +  defaults.email = "you@example.com";
> +  defaults.group = "nginx";

`enableACME` already handles this
```suggestion
```
