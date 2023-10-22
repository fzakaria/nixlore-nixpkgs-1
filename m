From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.sendtokodi: init at 0.9.557
Date: Sun, 22 Oct 2023 21:12:50 +0000
Message-ID: <262704.rc1367970452@nixpkgs.nixlore.dev>
In-Reply-To: <262704.rc1367921469@nixpkgs.nixlore.dev>
References: <262704@nixpkgs.nixlore.dev> <262704.rc1367921469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262704#discussion_r1367970452
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "firsttris";
> +    repo = "plugin.video.sendtokodi";
> +    rev = "v${version}";
> +    hash = "sha256-Ga+9Q7x8+sEmQmteHbSyCahZ/T/l28BAEM84w7bf7z8=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    inputstreamhelper

> I'm not quite sure how much of a hack we consider this to be, but it feels rather natural to me personally. No other Kodi addon does this though, so you might disagree 😅

i'm not sure why that is a hack... that is the intention of `pythonPath`... to add what a package requires to the `PYTHONPATH` that `kodi` uses - all good :+1:
