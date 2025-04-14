From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Mon, 14 Apr 2025 16:31:45 +0000
Message-ID: <397213.rc2042502052@nixpkgs.nixlore.dev>
In-Reply-To: <397213.rc2041114371@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev> <397213.rc2041114371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#discussion_r2042502052
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macpm/package.nix b/pkgs/by-name/ma/macpm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  format = "setuptools";
> +
> +  disabled = python3Packages.pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "visualcjy";
> +    repo = pname;
> +    rev = "7882d4c86c84bb23a8966ca57990de9b11397bd4";

@siriobalmelli Did you have any luck contacting the new developer? He hasn't enabled bug tracking on his fork, which is a bit sad as it hinders our ability to communicate with him.
