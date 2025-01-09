From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.plugins: add several plugins
Date: Thu, 09 Jan 2025 14:55:36 +0000
Message-ID: <352979.rc1908958404@nixpkgs.nixlore.dev>
In-Reply-To: <352979.rc1900084481@nixpkgs.nixlore.dev>
References: <352979@nixpkgs.nixlore.dev> <352979.rc1900084481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352979#discussion_r1908958404
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
> @@ -185,6 +309,37 @@
> [...]
> +        "243.22562.151": null,
> +        "243.22562.155": null,
> +        "243.22562.164": null,
> +        "243.22562.171": null,
> +        "243.22562.180": null,
> +        "243.22562.186": null,
> +        "243.22562.187": null
> +      },

I think this happens when there is no compatible version with any of the IDE versions we currently support. So I'd vote to drop this plugin.
