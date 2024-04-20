From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Fix systemd-vconsole-setup
Date: Sat, 20 Apr 2024 05:23:27 +0000
Message-ID: <299456.c2067560028@nixpkgs.nixlore.dev>
In-Reply-To: <299456@nixpkgs.nixlore.dev>
References: <299456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299456#issuecomment-2067560028
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this essentially undoing 18363cad? It seems to me that now you're always setting the console with systemd initrd.
