From: "ewancg" <ewancg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Mon, 27 Oct 2025 05:06:15 +0000
Message-ID: <354161.rc2464438625@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832192085@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832192085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r2464438625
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

I don't know of an appropriate place to make the issue
