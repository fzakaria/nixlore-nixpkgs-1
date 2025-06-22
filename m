From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Sun, 22 Jun 2025 03:16:41 +0000
Message-ID: <290485.c2993905250@nixpkgs.nixlore.dev>
In-Reply-To: <290485@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#issuecomment-2993905250
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would also be good to add an assertion to ensure that users don't set both `services.syncthing.settings.gui.password` and `services.syncthing.guiPasswordFile`
