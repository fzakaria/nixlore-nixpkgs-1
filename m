From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion: 0.0.9 -> 0.0.12
Date: Mon, 22 Apr 2024 11:44:29 +0000
Message-ID: <305055.rc1574616981@nixpkgs.nixlore.dev>
In-Reply-To: <305055.rc1574233192@nixpkgs.nixlore.dev>
References: <305055@nixpkgs.nixlore.dev> <305055.rc1574233192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305055#discussion_r1574616981
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -17,6 +17,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    propagatedBuildInputs = with python3.pkgs; [
>      pyqt5
> +    pyqt6

hmmm it could also be due to the libsforqt5.qtbase.. let me see if that changes anything
