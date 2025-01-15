From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-conventional-commits: init at 2.7.2
Date: Wed, 15 Jan 2025 15:12:41 +0000
Message-ID: <373930.rc1916831968@nixpkgs.nixlore.dev>
In-Reply-To: <373930.rc1916358402@nixpkgs.nixlore.dev>
References: <373930@nixpkgs.nixlore.dev> <373930.rc1916358402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373930#discussion_r1916831968
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-conventional-commits/package.nix b/pkgs/by-name/gi/git-conventional-commits/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/qoomon/git-conventional-commits";
> +    description = "Git Conventional Commits Util to generate Semantic Version and Markdown Change Log and Validate Commit Message";

Thank you! I have adopted your suggestion. However, I’m not sure about the style of description we should follow. Could you provide some guidance?
