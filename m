From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Sat, 24 May 2025 07:30:21 +0000
Message-ID: <406393.rc2105746965@nixpkgs.nixlore.dev>
In-Reply-To: <406393.rc2092286120@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev> <406393.rc2092286120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#discussion_r2105746965
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/richiejp/VoxInput";
> +    description = "Voice to text for any Linux app via dotool/uinput and the LocalAI/OpenAI transcription API";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.richiejp ];
> +    platforms = lib.platforms.unix;
> +    changelog = "https://github.com/richiejp/VoxInput/releases/tag/v${version}";

There will be a warning about this.
