From: "joyfulcat" <joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Wed, 12 Mar 2025 13:09:16 +0000
Message-ID: <388679.rc1991468394@nixpkgs.nixlore.dev>
In-Reply-To: <388679.rc1989417631@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.rc1989417631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r1991468394
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    pref("app.update.enabled", false);
> +    pref("browser.crashReports.unsubmittedCheck.enabled", false);
> +  '';
> +
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "waterfox";
> +  version = version;

You are right it was not necessarily needed before, but I also added `changelog = "https://github.com/BrowserWorks/Waterfox/releases/tag/${version}";` that now depends on it. 

I will keep it this way.
