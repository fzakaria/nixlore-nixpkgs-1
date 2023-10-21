From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: 0.1.4 -> 0.1.5
Date: Sat, 21 Oct 2023 16:19:01 +0000
Message-ID: <262500.rc1367755140@nixpkgs.nixlore.dev>
In-Reply-To: <262500.rc1367741913@nixpkgs.nixlore.dev>
References: <262500@nixpkgs.nixlore.dev> <262500.rc1367741913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262500#discussion_r1367755140
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/yazi/default.nix b/pkgs/applications/file-managers/yazi/default.nix
> @@ -60,6 +61,10 @@ rustPlatform.buildRustPackage rec {
>      ''
>        wrapProgram $out/bin/yazi \
>           --prefix PATH : "${makeBinPath runtimePaths}"
> +      installShellCompletion --cmd ${pname} \

> If we add this contribution, we need to change also [XYenon/nur-packages@2c201c1](https://github.com/XYenon/nur-packages/commit/2c201c14ded01af4f7325d5cdaf14b7ffe9f232d) @XYenon.

Yeah, I have updated my nur
