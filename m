From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopamine: init at 3.0.0-preview.26
Date: Wed, 29 May 2024 01:52:41 +0000
Message-ID: <315465.rc1618069884@nixpkgs.nixlore.dev>
In-Reply-To: <315465.rc1618066528@nixpkgs.nixlore.dev>
References: <315465@nixpkgs.nixlore.dev> <315465.rc1618066528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315465#discussion_r1618069884
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/digimezzo/dopamine/blob/${version}/CHANGELOG.md";
> +    description = "The audio player that keeps it simple";
> +    homepage = "https://github.com/digimezzo/dopamine";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "dopamine";
> +    maintainers = with lib.maintainers; [ Guanran928 ];
> +    platforms = lib.platforms.all;

Thanks, will squash when I got home.
