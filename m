From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-dl: use writableTmpDirAsHomeHook
Date: Thu, 17 Apr 2025 09:46:49 +0000
Message-ID: <398906.rc2048616414@nixpkgs.nixlore.dev>
In-Reply-To: <398906.rc2048533909@nixpkgs.nixlore.dev>
References: <398906@nixpkgs.nixlore.dev> <398906.rc2048533909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398906#discussion_r2048616414
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twitch-dl/package.nix b/pkgs/by-name/tw/twitch-dl/package.nix
> @@ -38,6 +39,7 @@ python3Packages.buildPythonApplication rec {
>  
>    nativeCheckInputs = [
>      python3Packages.pytestCheckHook
> +    writableTmpDirAsHomeHook

Oh right, Python packages have their phases ordered differently.. nevermind then.
