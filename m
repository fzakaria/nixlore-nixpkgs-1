From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Mon, 27 Jan 2025 08:18:33 +0000
Message-ID: <377105.rc1930124842@nixpkgs.nixlore.dev>
In-Reply-To: <377105.rc1929878605@nixpkgs.nixlore.dev>
References: <377105@nixpkgs.nixlore.dev> <377105.rc1929878605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377105#discussion_r1930124842
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/store-state-in-var-lib-tor.patch b/pkgs/by-name/va/vanguards/store-state-in-var-lib-tor.patch
> @@ -0,0 +1,16 @@
> [...]
> +--- a/vanguards-example.conf
> ++++ b/vanguards-example.conf
> +@@ -34,7 +34,7 @@
> + logfile =
> +
> + # Name of state file (with absolute path, or relative to current directory):
> +-state_file = vanguards.state
> ++state_file = /var/lib/tor/vanguards.state

you are right, I meant to remove it and forgot
