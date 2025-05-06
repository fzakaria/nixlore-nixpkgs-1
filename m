From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livekit-protocol: 1.0.2 -> 1.0.7
Date: Tue, 06 May 2025 08:05:52 +0000
Message-ID: <403901.rc2074945325@nixpkgs.nixlore.dev>
In-Reply-To: <403901.rc2074651244@nixpkgs.nixlore.dev>
References: <403901@nixpkgs.nixlore.dev> <403901.rc2074651244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403901#discussion_r2074945325
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/livekit-protocol/default.nix b/pkgs/development/python-modules/livekit-protocol/default.nix
> @@ -8,14 +8,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "livekit";
>      repo = "python-sdks";
> -    tag = "protocol-v${version}";
> -    hash = "sha256-1La7XYTo9onQFNx84CwabPM6N6LXIn/7swH50hFQvB8=";
> +    tag = "rtc-v${version}";

Indeed, there is no update: I made the PR https://github.com/NixOS/nixpkgs/pull/404310 to fix updateScripts
