From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/systemd-stage-1: Support resolved
Date: Wed, 22 May 2024 00:56:33 +0000
Message-ID: <304322.c2123683036@nixpkgs.nixlore.dev>
In-Reply-To: <304322@nixpkgs.nixlore.dev>
References: <304322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304322#issuecomment-2123683036
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we didn't have the necessary dbus files from systemd included. Fixed, and ready for review!
