From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Sat, 24 Aug 2024 13:41:16 +0000
Message-ID: <336137.rc1729991747@nixpkgs.nixlore.dev>
In-Reply-To: <336137.rc1724164376@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.rc1724164376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1729991747
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/update.py b/pkgs/applications/editors/kakoune/plugins/update.py
> @@ -21,30 +21,40 @@
>  )
>  import pluginupdate
> 
> -GET_PLUGINS = f"""(with import <localpkgs> {{}};
> +GET_PLUGINS = f"""with import <localpkgs> {{ }};

Thanks! It's on the list to go fix. I'm camping this weekend but will attend to it when back.
