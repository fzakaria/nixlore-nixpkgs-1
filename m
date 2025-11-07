From: "ewancg" <ewancg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Fri, 07 Nov 2025 21:53:38 +0000
Message-ID: <354161.rc2505654858@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832192085@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832192085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r2505654858
X-GitHub-Login: ewancg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +      genericName = "TeamSpeak";
> +      categories = [ "Network" ];
> +    })
> +  ];
> +
> +  qtWrapperArgs = [
> +    # wayland is currently broken, remove when TS3 fixes that
> +    "--set QT_QPA_PLATFORM xcb"

I'm not sure what will be different, but I've made the issue: https://github.com/NixOS/nixpkgs/issues/459583
