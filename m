From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reactionmenu: init at 3.1.7
Date: Sat, 12 Apr 2025 00:50:59 +0000
Message-ID: <397413.rc2040468436@nixpkgs.nixlore.dev>
In-Reply-To: <397413.rc2040282471@nixpkgs.nixlore.dev>
References: <397413@nixpkgs.nixlore.dev> <397413.rc2040282471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397413#discussion_r2040468436
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reactionmenu/default.nix b/pkgs/development/python-modules/reactionmenu/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "3.1.7";
> +in
> +buildPythonPackage {
> +  inherit pname version;
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ENo8GWbeK2Jk/N9yU3NIkjxeFRUBZEN1wl9DC/2HBGM=";
> +  };

I was already aware about using pname in src but I thought it only applied when using `fetchFromGitHub` or similar. Changed it to include the changes described though.
