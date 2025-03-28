From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Fri, 28 Mar 2025 15:01:21 +0000
Message-ID: <387511.r2725844626@nixpkgs.nixlore.dev>
In-Reply-To: <387511@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#pullrequestreview-2725844626
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The example and release notes look good!

> Also I wanted to clear up from earlier, you don't need to restart the system to apply changes to the config

Thanks for the clarification, I was confused because there was no systemd service in this PR's nixos module, and there was in home-manager. Now I see the systemd service comes from the package, and by restarting it I see the new configuration being applied.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
