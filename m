From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.sponsorblock: init at 0.5.0
Date: Sun, 04 Feb 2024 15:09:07 +0000
Message-ID: <286241.rc1477340818@nixpkgs.nixlore.dev>
In-Reply-To: <286241.patch.e2381a3ae0a7@nixpkgs.nixlore.dev>
References: <286241@nixpkgs.nixlore.dev> <286241.patch.e2381a3ae0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286241#discussion_r1477340818
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/sponsorblock/default.nix b/pkgs/applications/video/kodi/addons/sponsorblock/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  passthru = {
> +    pythonPath = "resources/lib";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/siku2/script.service.sponsorblock";
> +    description = "An unofficial port of the SponsorBlock browser extension. It works as an extension to the YouTube Plugin. Once installed, the add-on will automatically skip sponsor segments in all YouTube and Invidious videos you watch.";

`description` should be very short, please see other packages for examples
you want `longDescription`
