From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resonance: init at 0-unstable-2023-06-06
Date: Wed, 31 Jan 2024 11:27:26 +0000
Message-ID: <285241.rc1472688900@nixpkgs.nixlore.dev>
In-Reply-To: <285241.rc1472683559@nixpkgs.nixlore.dev>
References: <285241@nixpkgs.nixlore.dev> <285241.rc1472683559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285241#discussion_r1472688900
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resonance/package.nix b/pkgs/by-name/re/resonance/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Intuitive GTK4/LibAdwaita music player";
> +    homepage = "https://github.com/nate-xyz/resonance";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    mainProgram = "resonance";
> +    maintainers = with maintainers; [Guanran928];

Yeah... my bad.. didn't check my rebase.
