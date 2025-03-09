From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:41:06 +0000
Message-ID: <385145.rc1986340020@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986340020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.md b/nixos/modules/services/web-apps/opencloud.md
> @@ -0,0 +1,110 @@
> [...]
> +
> +## Basic usage {#module-services-opencloud-basic-usage}
> +
> +OpenCloud is a golang application and does not require an HTTP server (such as
> +nginx) in front of it, though you may optionally use one if you will.
> +
> +OpenCloud is configured using a combination of yaml and environment
> +variables. It is recommended to familiarize yourself with upstream's available

```suggestion
variables. You can find find the full documentation at <insert link here>.
```
