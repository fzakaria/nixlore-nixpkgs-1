From: "miampf" <miampf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanri: init at 0.8.1
Date: Sat, 28 Feb 2026 20:44:01 +0000
Message-ID: <422496.rc2867870755@nixpkgs.nixlore.dev>
In-Reply-To: <422496.rc2189025192@nixpkgs.nixlore.dev>
References: <422496@nixpkgs.nixlore.dev> <422496.rc2189025192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422496#discussion_r2867870755
X-GitHub-Login: miampf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanri/package.nix b/pkgs/by-name/ka/kanri/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  preBuild = ''
> +    yarn --offline generate
> +  '';
> +
> +  meta = {
> +    description = "Modern, minimalist Kanban board that works offline";
> +    homepage = "https://www.kanriapp.com/";
> +    license = lib.licenses.gpl3;

> Sorry for necrobumping but this seems like a very odd and misleading choice - many, if not most, open source projects retain copyright over their branding, names, logos, etc. For example, Firefox:
> 
> > You are not granted rights or licenses to the trademarks of the
> Mozilla Foundation or any party, including without limitation the
> Firefox name or logo.
> 
> https://github.com/mozilla-firefox/firefox/tree/main?tab=License-1-ov-file#readme

Hi there, I'm very open to change this, I just did not know how to deal with that in a packaging context since I didn't encounter it before. Feel free to create a PR and I can address it tomorrow :)
