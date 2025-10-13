From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-vdagent: init
Date: Mon, 13 Oct 2025 19:00:44 +0000
Message-ID: <266080.c3398706732@nixpkgs.nixlore.dev>
In-Reply-To: <266080@nixpkgs.nixlore.dev>
References: <266080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266080#issuecomment-3398706732
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is now necessary after the update to 0.23.0. Otherwise clipboard syncing or display resize doesn't work for me.

EDIT: not sure why the autostart desktop entry doesn't work anymore.
