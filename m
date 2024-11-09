From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zepp-simulator: init at 2.0.2
Date: Sat, 09 Nov 2024 11:15:21 +0000
Message-ID: <346379.rc1835342007@nixpkgs.nixlore.dev>
In-Reply-To: <346379.patch.6791b9d24963@nixpkgs.nixlore.dev>
References: <346379@nixpkgs.nixlore.dev> <346379.patch.6791b9d24963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346379#discussion_r1835342007
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zepp-simulator/package.nix b/pkgs/by-name/ze/zepp-simulator/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "simulator";
> +      genericName = "Simulator";
> +      desktopName = "Zepp OS Simulator";
> +      comment = "Zepp OS Simulator";

`warning: value "Zepp OS Simulator" for key "Comment" in group "Desktop Entry" looks the same as that of key "Name"`
