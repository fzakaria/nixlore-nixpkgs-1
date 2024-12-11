From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: add timeout option for devices
Date: Wed, 11 Dec 2024 18:05:08 +0000
Message-ID: <359882.c2536726096@nixpkgs.nixlore.dev>
In-Reply-To: <359882@nixpkgs.nixlore.dev>
References: <359882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359882#issuecomment-2536726096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't this be done via the systemd United way more easily? There the devices itself can be set to have a timeout and on failure you could shutdown.
