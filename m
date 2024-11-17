From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Sun, 17 Nov 2024 18:22:40 +0000
Message-ID: <355416.r2441118936@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#pullrequestreview-2441118936
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we should provide some information about setting `systemd.user.services.hypridle.wantedBy` to other values to allow using hypridle with other compositors.

I'd prefer this over duplicating the `wantedBy` option.

Reviewed-by: fufexan <fufexan@users.noreply.github.com>
