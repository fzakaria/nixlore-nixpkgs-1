From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Thu, 16 Jan 2025 20:01:48 +0000
Message-ID: <374132.rc1919132076@nixpkgs.nixlore.dev>
In-Reply-To: <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1919132076
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vencloud.md b/nixos/modules/services/web-servers/vencloud.md
> @@ -0,0 +1,7 @@
> +# Vencloud {#module-services-vencloud}
> +
> +[Vencloud](https://github.com/vencord/vencloud) is a cloud settings sync API for [Vencord](https://github.com/Vendicated/Vencord).
> +
> +## Basic Usage {#module-services-vencord-basic-usage}

```suggestion
## Basic Usage {#module-services-vencloud-basic-usage}
```
This also needs to be updated for that to work
