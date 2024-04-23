From: "Cu3PO42" <Cu3PO42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtklock: 2.1.0 -> 3.0.0; gtk-session-lock: init at 0.2.0
Date: Tue, 23 Apr 2024 17:35:23 +0000
Message-ID: <305361.rc1576636848@nixpkgs.nixlore.dev>
In-Reply-To: <305361.rc1574999678@nixpkgs.nixlore.dev>
References: <305361@nixpkgs.nixlore.dev> <305361.rc1574999678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305361#discussion_r1576636848
X-GitHub-Login: Cu3PO42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-session-lock/package.nix b/pkgs/by-name/gt/gtk-session-lock/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  doCheck = false;
> +
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "A library to use GTK 3 to build screen lockers using ext-session-lock-v1 protocol";
> +    homepage = "https://github.com/Cu3PO42/gtk-session-lock";
> +    # The author stated "GTK Session Lock is licensed under the GNU General

I was on the fence on what to put in the `meta` attribute. Neither GPL-3.0-only nor GPL-3.0-or-later fully capture what I want, specifically in regards to contributions. I do agree, however, that GPL-3.0-only is the more reasonable choice and will be changing it upstream.

For now, I am releasing the library as GPLv3 only. Should a later version of GPL be released that I find reasonable for the project, I'd also like to license it as such. However, I also don't want to ask any and all contributors to assign me their copyright. Hence I put the provision "GPL 3 or any later version once I approve it" in the original license that contributors submit patches under.

Seeing all of the confusion this has caused, I will try and think of a different approach.
