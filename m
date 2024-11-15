From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.smartskip: init at 0-unstable-2023-11-25
Date: Fri, 15 Nov 2024 00:57:36 +0000
Message-ID: <346294.rc1843060288@nixpkgs.nixlore.dev>
In-Reply-To: <346294.rc1842683429@nixpkgs.nixlore.dev>
References: <346294@nixpkgs.nixlore.dev> <346294.rc1842683429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346294#discussion_r1843060288
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/smartskip.nix b/pkgs/applications/video/mpv/scripts/smartskip.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0-unstable-2023-11-25";
> +
> +  scriptPath = "scripts/SmartSkip.lua";
> +  src = fetchFromGitHub {
> +    owner = "Eisa01";
> +    repo = "mpv-scripts";
> +    rev = "48d68283cea47ff8e904decc9003b3abc3e2123e";
> +    sha256 = "sha256-95CAKjBRELX2f7oWSHFWJnI0mikAoxhfUphe9k51Qf4=";

Made the changes and fixed the commit message
