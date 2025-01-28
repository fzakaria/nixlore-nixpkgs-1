From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Tue, 28 Jan 2025 16:36:57 +0000
Message-ID: <367496.r2578834289@nixpkgs.nixlore.dev>
In-Reply-To: <367496@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#pullrequestreview-2578834289
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also why in the world are we running `sudo` in a systemd service that can arbitrarily set the user? Shouldn't we figure out why it's running as root in the first place when `serviceConfig.User` is already set?
