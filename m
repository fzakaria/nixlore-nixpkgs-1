From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: fix broken package updates
Date: Sun, 06 Apr 2025 12:32:43 +0000
Message-ID: <394337.c2781400290@nixpkgs.nixlore.dev>
In-Reply-To: <394337@nixpkgs.nixlore.dev>
References: <394337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394337#issuecomment-2781400290
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mrubli, someone else made a PR to fix the problem with udev: https://github.com/NixOS/nixpkgs/pull/394566, it's a bit more accurate than including systemd, so can you please drop that commit.
I have a completely white window when the JxBrowser is showing, so I can't test anything because it just doesn't work for me no matter what I do. Your fix for updating the packages seems good though. So I will accept that.
