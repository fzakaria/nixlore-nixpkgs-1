From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demucs-cpp: init at 0.0.4-alpha
Date: Wed, 13 Nov 2024 14:33:33 +0000
Message-ID: <355508.rc1840429879@nixpkgs.nixlore.dev>
In-Reply-To: <355508.patch.475ef358c517@nixpkgs.nixlore.dev>
References: <355508@nixpkgs.nixlore.dev> <355508.patch.475ef358c517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355508#discussion_r1840429879
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/demucs-cpp/package.nix b/pkgs/by-name/de/demucs-cpp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv *.cpp.main $out/bin
> +  '';
> +
> +  meta = with lib; {

`with lib` -> `lib.licences.mit`, etc
