From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] handheld-daemon-ui: init at 3.2.3
Date: Tue, 09 Jul 2024 15:13:26 +0000
Message-ID: <305027.c2217989083@nixpkgs.nixlore.dev>
In-Reply-To: <305027@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027#issuecomment-2217989083
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably also want `options.services.handheld-daemon.ui.enable` to default to `options.services.handheld-daemon.enable` in [`nixos/modules/services/hardware/handheld-daemon.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/handheld-daemon.nix), and pull this package in when true.
