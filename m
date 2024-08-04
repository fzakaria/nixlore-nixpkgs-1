From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: remove "$src is not a directory" logspam
Date: Sun, 04 Aug 2024 07:24:28 +0000
Message-ID: <332180.c2267389508@nixpkgs.nixlore.dev>
In-Reply-To: <332180@nixpkgs.nixlore.dev>
References: <332180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332180#issuecomment-2267389508
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix log .#linux_latest | rg "not a directory"` gives nothing now.
