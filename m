From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miunlocktool: init at 1.5.9
Date: Wed, 28 May 2025 11:04:53 +0000
Message-ID: <411647.rc2111574251@nixpkgs.nixlore.dev>
In-Reply-To: <411647.patch.d48bbfa9bbc1@nixpkgs.nixlore.dev>
References: <411647@nixpkgs.nixlore.dev> <411647.patch.d48bbfa9bbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411647#discussion_r2111574251
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miunlocktool/package.nix b/pkgs/by-name/mi/miunlocktool/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    wrapProgram $out/bin/miunlocktool \
> +    --prefix PATH : ${android-tools}/bin
> +  '';
> +
> +  meta = {
> +    description = "Mi Account Unlock Tool";
> +    homepage = "https://github.com/offici5l/MiUnlockTool";
> +    license = lib.licenses.unfreeRedistributable;

Sorry, looked into different tab in browser. Fixed
