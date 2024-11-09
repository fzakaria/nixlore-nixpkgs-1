From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zepp-simulator: init at 2.0.2
Date: Sat, 09 Nov 2024 11:15:05 +0000
Message-ID: <346379.rc1835341955@nixpkgs.nixlore.dev>
In-Reply-To: <346379.patch.6791b9d24963@nixpkgs.nixlore.dev>
References: <346379@nixpkgs.nixlore.dev> <346379.patch.6791b9d24963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346379#discussion_r1835341955
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zepp-simulator/package.nix b/pkgs/by-name/ze/zepp-simulator/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +      icon = "simulator";
> +      tryExec = "simulator";
> +      exec = "simulator %U";
> +      startupWMClass = "simulator";
> +      categories = [
> +        "Application"
> +        "Development"
> +      ];

`warning: value "Application;Development" for key "Categories" in group "Desktop Entry" contains a deprecated value "Application"`
