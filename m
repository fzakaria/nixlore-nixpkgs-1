From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langchain-google-genai: init at 2.1.5
Date: Thu, 12 Jun 2025 15:39:57 +0000
Message-ID: <416029.rc2143091605@nixpkgs.nixlore.dev>
In-Reply-To: <416029.patch.af9937b22486@nixpkgs.nixlore.dev>
References: <416029@nixpkgs.nixlore.dev> <416029.patch.af9937b22486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416029#discussion_r2143091605
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "langchain-google-genai==([0-9.]+)"
> +    ];
> +  };
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
