From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.systemd-initrd-bridge: fix failing test
Date: Thu, 12 Sep 2024 05:30:39 +0000
Message-ID: <341298.c2345307304@nixpkgs.nixlore.dev>
In-Reply-To: <341298@nixpkgs.nixlore.dev>
References: <341298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341298#issuecomment-2345307304
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually wait, shouldn't these lines be accomplishing this?

https://github.com/NixOS/nixpkgs/blob/d82d47d6027e5588ebde62d4553607479bc5dd56/nixos/tests/systemd-initrd-bridge.nix#L37-L38
