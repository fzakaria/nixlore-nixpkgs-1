From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add boot.initrd.systemd.users.<name>.home
Date: Mon, 18 Dec 2023 15:30:51 +0000
Message-ID: <274398.r1787169494@nixpkgs.nixlore.dev>
In-Reply-To: <274398@nixpkgs.nixlore.dev>
References: <274398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274398#pullrequestreview-1787169494
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was reluctant enough to add `shell` to initrd users. Users/groups are barely supposed to exist in initrd in the first place. I'm not too keen to add a home too.
