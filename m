From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: skip loading key if we already have it
Date: Fri, 07 Jun 2024 04:12:04 +0000
Message-ID: <316695.r2103602959@nixpkgs.nixlore.dev>
In-Reply-To: <316695@nixpkgs.nixlore.dev>
References: <316695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316695#pullrequestreview-2103602959
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> but I'm not aware of any way of checking if the correct key for a filesystem is already loaded.

Do you think we could check the kernel keyring somehow? I'm *very* inexperienced with the keyring. If not, this is a case where I honestly think we should fix it upstream and add the necessary flag / command to bcacehfs.
