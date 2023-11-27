From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invidtui: init at 0.3.6
Date: Mon, 27 Nov 2023 19:43:55 +0000
Message-ID: <270410.rc1406669192@nixpkgs.nixlore.dev>
In-Reply-To: <270410.patch.78944ff7a320@nixpkgs.nixlore.dev>
References: <270410@nixpkgs.nixlore.dev> <270410.patch.78944ff7a320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270410#discussion_r1406669192
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidtui/package.nix b/pkgs/by-name/in/invidtui/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://darkhz.github.io/";
> +    description =
> +      "invidtui is an invidious client, which fetches data from invidious instances and displays a user interface in the terminal(TUI), and allows for selecting and playing Youtube audio and video.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rettetdemdativ ];

`meta.mainProgram` should be set
