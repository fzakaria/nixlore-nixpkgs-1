From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: use unique path for devicetree blob
Date: Sat, 24 Aug 2024 19:54:14 +0000
Message-ID: <336263.c2308520052@nixpkgs.nixlore.dev>
In-Reply-To: <336263@nixpkgs.nixlore.dev>
References: <336263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336263#issuecomment-2308520052
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There was also a bit of concern about the mixing of `pathlib` and `os.path`

I changed to remove `pathlib` for now to remain consistent with the rest of the script
