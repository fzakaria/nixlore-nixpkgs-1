From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshx: init at unstable-2023-11-04
Date: Tue, 07 Nov 2023 09:11:06 +0000
Message-ID: <265822.c1798092941@nixpkgs.nixlore.dev>
In-Reply-To: <265822@nixpkgs.nixlore.dev>
References: <265822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265822#issuecomment-1798092941
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package should be added under the `pkgs/by-name/so/some-example/package.nix` if possible as it's the new preferred way to add packages (:

Where can I find details on that? Searching [the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/) for `by-name` yields no results. Is the format the same? Do I have to still add them to `all-packages.nix` aswell? 

EDIT: I moved it, inferring from other packages. Let me hear if this is the correct way, I still think this should be documented somewhere that can easily be found.
