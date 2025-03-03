From: "harryposner" <harryposner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osc: init at 0.4.7
Date: Mon, 03 Mar 2025 03:12:35 +0000
Message-ID: <380765.rc1976822738@nixpkgs.nixlore.dev>
In-Reply-To: <380765.rc1976021018@nixpkgs.nixlore.dev>
References: <380765@nixpkgs.nixlore.dev> <380765.rc1976021018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380765#discussion_r1976822738
X-GitHub-Login: harryposner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osc/package.nix b/pkgs/by-name/os/osc/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = {
> +    description = "Command line tool to access the system clipboard from anywhere using the ANSI OSC52 sequence";
> +    longDescription = ''
> +      osc provides the commands osc copy, which copies stdin to the system clipboard, and osc paste, which outputs system clipboard contents to stdout.
> +      System clipboard access includes writing (i.e. copy) and reading (i.e. paste), even while logged into a remote machine via ssh.
> +    '';
> +    homepage = "https://github.com/theimpostor/osc";

Done. What's the reason for replacing `homepage` with `changelog` instead of having both?
