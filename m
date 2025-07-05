From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: document nextcloud-occ command
Date: Sat, 05 Jul 2025 07:50:52 +0000
Message-ID: <422639.rc2186934922@nixpkgs.nixlore.dev>
In-Reply-To: <422639.patch.5a6f0a43ae1d@nixpkgs.nixlore.dev>
References: <422639@nixpkgs.nixlore.dev> <422639.patch.5a6f0a43ae1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422639#discussion_r2186934922
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
> @@ -56,6 +56,35 @@ it's needed to add them to
> [...]
> +        LoadCredential
> +        KillMode;
> +    };
> +  };
> +}
> +```
> +
> +Please note that the options required are subjet to change. Please make sure to read the

```suggestion
Please note that the options required are subject to change. Please make sure to read the
```
