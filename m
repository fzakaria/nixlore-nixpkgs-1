From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedriver: ERR Failed to start unit
Date: Mon, 26 Feb 2024 18:13:57 +0000
Message-ID: <291608.c1964818884@nixpkgs.nixlore.dev>
In-Reply-To: <291608@nixpkgs.nixlore.dev>
References: <291608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291608#issuecomment-1964818884
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on it, I'm testing locally. Will do the PR ASAP.

Sorry for the inconvenience!

In the meantime you can create the service manually (the nix way) using `systemd.user.services` in your home manager configuration
