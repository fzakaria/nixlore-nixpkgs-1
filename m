From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix: substitute matrix_upload
Date: Thu, 02 May 2024 23:49:13 +0000
Message-ID: <308652.rc1588535203@nixpkgs.nixlore.dev>
In-Reply-To: <308652.rc1588532783@nixpkgs.nixlore.dev>
References: <308652@nixpkgs.nixlore.dev> <308652.rc1588532783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308652#discussion_r1588535203
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
> @@ -91,6 +91,7 @@ in buildPythonPackage {
>      addToSearchPath program_PYTHONPATH $out/${python.sitePackages}
>      patchPythonScript $out/share/matrix.py
>      substituteInPlace $out/${python.sitePackages}/matrix/server.py --replace \"matrix_sso_helper\" \"$out/bin/matrix_sso_helper\"
> +    substituteInPlace $out/${python.sitePackages}/matrix/uploads.py --replace \"matrix_upload\" \"$out/bin/matrix_upload\"

whole file in a separate commit would be ideal.
