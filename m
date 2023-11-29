From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invidtui: init at 0.3.6
Date: Wed, 29 Nov 2023 23:36:42 +0000
Message-ID: <270410.rc1409991746@nixpkgs.nixlore.dev>
In-Reply-To: <270410.patch.78944ff7a320@nixpkgs.nixlore.dev>
References: <270410@nixpkgs.nixlore.dev> <270410.patch.78944ff7a320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270410#discussion_r1409991746
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidtui/package.nix b/pkgs/by-name/in/invidtui/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +          --replace "\"mpv\"" "\"${mpv}/bin/mpv\"" \
> +          --replace "\"yt-dlp\"" "\"${yt-dlp}/bin/yt-dlp\""
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://darkhz.github.io/";
> +    description =
> +      "invidtui is an invidious client, which fetches data from invidious instances and displays a user interface in the terminal(TUI), and allows for selecting and playing Youtube audio and video.";

```suggestion
    description = "An invidious TUI client";
```

Descriptions should be short and to the point.
