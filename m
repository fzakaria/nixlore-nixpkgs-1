From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Sun, 26 Oct 2025 14:55:22 +0000
Message-ID: <354161.rc2463864407@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832192085@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832192085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r2463864407
X-GitHub-Login: Atemu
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

I'd prefer to discuss this in a separate issue rather than a PR comment.
