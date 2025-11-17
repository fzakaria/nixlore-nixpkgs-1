From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: init at 49.1
Date: Mon, 17 Nov 2025 14:03:06 +0000
Message-ID: <392984.rc2534198600@nixpkgs.nixlore.dev>
In-Reply-To: <392984.rc2532272537@nixpkgs.nixlore.dev>
References: <392984@nixpkgs.nixlore.dev> <392984.rc2532272537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392984#discussion_r2534198600
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/de.capypara.FieldMonitor --prefix PATH ':' "$out/libexec"
> +  '';
> +
> +  nativeBuildInputs = [
> +    appstream
> +    appstream-glib

Oh, I see, makes sense!
