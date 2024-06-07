From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-tmpfiles: add systemd.user.tmpfiles.settings and systemd.user.tmpfiles.users.<name>.settings
Date: Fri, 07 Jun 2024 03:55:35 +0000
Message-ID: <317383.c2153837391@nixpkgs.nixlore.dev>
In-Reply-To: <317383@nixpkgs.nixlore.dev>
References: <317383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317383#issuecomment-2153837391
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we should be able to factor out all those options that this has in common with `systemd.tmpfiles.settings`?
