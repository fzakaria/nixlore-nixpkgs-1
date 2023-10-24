From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/sway: add enableRealtime option"
Date: Tue, 24 Oct 2023 19:37:14 +0000
Message-ID: <263206.c1777906863@nixpkgs.nixlore.dev>
In-Reply-To: <263206@nixpkgs.nixlore.dev>
References: <263206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263206#issuecomment-1777906863
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe just reimplement this option using PAM limits and keep disabled by default since I think people should at least understand the implications of raising the PAM limit level before applying.
