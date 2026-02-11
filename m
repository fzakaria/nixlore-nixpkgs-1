From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix LightDM being unable to launch UWSM wayland sessions
Date: Wed, 11 Feb 2026 20:54:18 +0000
Message-ID: <398809.rc2795483054@nixpkgs.nixlore.dev>
In-Reply-To: <398809.patch.ba5259530000@nixpkgs.nixlore.dev>
References: <398809@nixpkgs.nixlore.dev> <398809.patch.ba5259530000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398809#discussion_r2795483054
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15950,6 +15932,12 @@
>      githubId = 1433367;
>      name = "Marc Fontaine";
>    };
> +  magic_rb = {
> +    name = "Richard Brežák";
> +    matrix = "@magic_rb:redalder.org";
> +    github = "magic_rb";

```suggestion
    github = "MagicRB";
```
https://api.github.com/user/8005463
