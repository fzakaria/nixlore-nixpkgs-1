From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add an option to ignore warnings
Date: Thu, 09 May 2024 09:26:16 +0000
Message-ID: <310199.c2102292687@nixpkgs.nixlore.dev>
In-Reply-To: <310199@nixpkgs.nixlore.dev>
References: <310199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310199#issuecomment-2102292687
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be easier to configure `SuccessExitStatus=` for the systemd service instead.
