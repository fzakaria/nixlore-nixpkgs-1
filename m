From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hidviz: Init at 0.2
Date: Fri, 12 Apr 2024 23:00:44 +0000
Message-ID: <303695.rc1563317702@nixpkgs.nixlore.dev>
In-Reply-To: <303695.patch.d3992ec28ba6@nixpkgs.nixlore.dev>
References: <303695@nixpkgs.nixlore.dev> <303695.patch.d3992ec28ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303695#discussion_r1563317702
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidviz/package.nix b/pkgs/by-name/hi/hidviz/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hidviz/hidviz";
> +    description = "A GUI application for in-depth analysis of USB HID class devices.";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [];

Would you be willing to add yourself as a maintainer as well?

You can add it in this PR in a separate commit if you would like!

We prefer not to merge packages without a listed maintainer, especially leaf packages, since there will be no one to ping for questions or for testing PRs
