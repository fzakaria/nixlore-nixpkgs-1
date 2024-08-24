From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: use unique path for devicetree blob
Date: Sat, 24 Aug 2024 19:15:07 +0000
Message-ID: <336263.r2258898663@nixpkgs.nixlore.dev>
In-Reply-To: <336263@nixpkgs.nixlore.dev>
References: <336263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336263#pullrequestreview-2258898663
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There was also a bit of concern about the mixing of `pathlib` and `os.path`, but I'm not sure how important that may or may not be.
