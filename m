From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: mullvad-vpn 2024.6 -> 2024.7
Date: Wed, 06 Nov 2024 13:26:50 +0000
Message-ID: <353798.c2459750889@nixpkgs.nixlore.dev>
In-Reply-To: <353798@nixpkgs.nixlore.dev>
References: <353798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353798#issuecomment-2459750889
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at that issue, and I found a solution.
(I didn't `services.mullvad-vpn.package = pkgs.mullvad-vpn;`)
but I think it is a valid issue.
maybe can we make a new issue about this?
