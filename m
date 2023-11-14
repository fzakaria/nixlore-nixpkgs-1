From: "acuteenvy" <acuteenvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlrc: init at 1.7.1
Date: Tue, 14 Nov 2023 17:15:02 +0000
Message-ID: <265908.rc1392949977@nixpkgs.nixlore.dev>
In-Reply-To: <265908.rc1392764789@nixpkgs.nixlore.dev>
References: <265908@nixpkgs.nixlore.dev> <265908.rc1392764789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265908#discussion_r1392949977
X-GitHub-Login: acuteenvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlrc/package.nix b/pkgs/by-name/tl/tlrc/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --fish $releaseDir/build/tlrc-*/out/tldr.fish
> +  '';
> +
> +  meta = with lib; {
> +    description = "Official tldr client written in Rust";
> +    homepage = "https://github.com/tldr-pages/tlrc";
> +    changelog = "https://github.com/tldr-pages/tlrc/releases/tag/v${version}";
> +    license = licenses.mit;

There are 17 packages using `license = with licenses; [ mit ]` and 5412 packages using `license = licenses.mit`. Are you sure this is preferred?
