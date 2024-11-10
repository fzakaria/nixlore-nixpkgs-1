From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexapdf: init at 1.0.2
Date: Sun, 10 Nov 2024 19:48:06 +0000
Message-ID: <313917.rc1835768734@nixpkgs.nixlore.dev>
In-Reply-To: <313917.rc1611248079@nixpkgs.nixlore.dev>
References: <313917@nixpkgs.nixlore.dev> <313917.rc1611248079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313917#discussion_r1835768734
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexapdf/package.nix b/pkgs/by-name/he/hexapdf/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  passthru.updateScript = bundlerUpdateScript "hexapdf";
> +
> +  meta = with lib; {
> +    description = "Versatile PDF creation and manipulation library";
> +    homepage = "https://hexapdf.gettalong.org/";
> +    changelog = "https://github.com/gettalong/hexapdf/blob/master/CHANGELOG.md";
> +    license = licenses.agpl3Only;

The website states:
> Everything that is available in the commercial version is also available in the AGPL version

So I would say agpl3Only is fine.
