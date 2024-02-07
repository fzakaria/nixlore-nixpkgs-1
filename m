From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.sponsorblock: init at 0.5.0
Date: Wed, 07 Feb 2024 09:28:16 +0000
Message-ID: <286241.rc1481169272@nixpkgs.nixlore.dev>
In-Reply-To: <286241.rc1477340818@nixpkgs.nixlore.dev>
References: <286241@nixpkgs.nixlore.dev> <286241.rc1477340818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286241#discussion_r1481169272
X-GitHub-Login: amalgame21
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

Thanks you for your advice. I have shortened the description.
