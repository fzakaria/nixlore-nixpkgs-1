From: "Kiyotoko" <Kiyotoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beyond-all-reason: init at 1.2988.0
Date: Tue, 15 Apr 2025 16:44:01 +0000
Message-ID: <398686.rc2045053679@nixpkgs.nixlore.dev>
In-Reply-To: <398686.rc2044861648@nixpkgs.nixlore.dev>
References: <398686@nixpkgs.nixlore.dev> <398686.rc2044861648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398686#discussion_r2045053679
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.beyondallreason.info/";
> +    downloadPage = "https://www.beyondallreason.info/download";
> +    description = "Free Real Time Strategy Game with a grand scale and full physical simulation in a sci-fi setting.";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [

I added the changes with the new commit.
