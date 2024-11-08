From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pluginupdate.py: fix bugs and add improvements; vimPlugins: sort properly
Date: Fri, 08 Nov 2024 23:23:22 +0000
Message-ID: <353786.rc1835151072@nixpkgs.nixlore.dev>
In-Reply-To: <353786.patch.a6fe798a015a@nixpkgs.nixlore.dev>
References: <353786@nixpkgs.nixlore.dev> <353786.patch.a6fe798a015a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353786#discussion_r1835151072
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/update.py b/pkgs/applications/editors/kakoune/plugins/update.py
> @@ -2,47 +2,63 @@
> [...]
>  sys.path.insert(
>      0, os.path.join(ROOT.parent.parent.parent.parent.parent, "maintainers", "scripts")
>  )
>  import pluginupdate
> 
> -GET_PLUGINS = f"""(with import <localpkgs> {{}};
> +GET_PLUGINS = f"""(
> +with import <localpkgs> {{ }};

I also manually formatted this with `nixfmt-rfc-style`
