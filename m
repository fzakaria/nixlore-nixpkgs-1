From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-wavedrom: init at 3.0.4
Date: Tue, 31 Oct 2023 14:54:26 +0000
Message-ID: <264321.c1787382521@nixpkgs.nixlore.dev>
In-Reply-To: <264321@nixpkgs.nixlore.dev>
References: <264321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264321#issuecomment-1787382521
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the package name in the commit message is an alias, ofborg will not start the build. So unfortunately I have to call it manually.
python3Packages is a commonly used alias, but I recommend the current python311Packages.
