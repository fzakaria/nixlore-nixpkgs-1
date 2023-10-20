From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] nixos/users-groups: add new xdg-compliant paths to `environment.profiles`
Date: Fri, 20 Oct 2023 15:14:31 +0000
Message-ID: <262129.rc1367129970@nixpkgs.nixlore.dev>
In-Reply-To: <262129.patch.fe829ca1b725@nixpkgs.nixlore.dev>
References: <262129@nixpkgs.nixlore.dev> <262129.patch.fe829ca1b725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262129#discussion_r1367129970
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -686,6 +686,8 @@ in {
>  
>      environment.profiles = [
>        "$HOME/.nix-profile"
> +      "\${XDG_STATE_HOME}/nix/profile"

Why is the XDG_STATE_HOME line using a different environment expansion syntax?
