From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.proton-vpn-network-manager: 0.5.2 -> 0.6.3
Date: Fri, 20 Sep 2024 11:57:12 +0000
Message-ID: <343208.c2363558123@nixpkgs.nixlore.dev>
In-Reply-To: <343208@nixpkgs.nixlore.dev>
References: <343208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343208#issuecomment-2363558123
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've split the package update (and the removal of the other 2 packages from protonvpn-app) in one commit since the package covers everything now.
The second commit removes the deprecated packages and creates an alias for them to the recommended package to be used from now on.
