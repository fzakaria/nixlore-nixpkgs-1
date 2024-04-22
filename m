From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion: 0.0.9 -> 0.0.12
Date: Mon, 22 Apr 2024 07:09:06 +0000
Message-ID: <305055.rc1574233192@nixpkgs.nixlore.dev>
In-Reply-To: <305055.patch.ce6fec65864a@nixpkgs.nixlore.dev>
References: <305055@nixpkgs.nixlore.dev> <305055.patch.ce6fec65864a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305055#discussion_r1574233192
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -17,6 +17,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    propagatedBuildInputs = with python3.pkgs; [
>      pyqt5
> +    pyqt6

Do we need both 5 and 6?
