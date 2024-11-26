From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lockbook: init at 0.9.15
Date: Tue, 26 Nov 2024 18:41:27 +0000
Message-ID: <358794.rc1859068257@nixpkgs.nixlore.dev>
In-Reply-To: <358794.rc1857329799@nixpkgs.nixlore.dev>
References: <358794@nixpkgs.nixlore.dev> <358794.rc1857329799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358794#discussion_r1859068257
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = with lib; {
> +    description = "CLI for Lockbook: Encrypted Notebook.";
> +    longDescription = "Write notes, sketch ideas, and store files in one secure place. Share seamlessly, keep data synced, and access it on any platform—even offline. Lockbook encrypts files so even we can’t see them, but don’t take our word for it: Lockbook is 100% open-source.";
> +    homepage = "https://lockbook.net";
> +    license = licenses.unlicense;
> +    platforms = platforms.all;
> +    changelog = "https://github.com/lockbook/lockbook/releases";
> +    maintainers = [ maintainers.parth ];

✅ 5a073b503d813580ee4ddf26beff5766db2656e2
