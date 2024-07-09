From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.hdmedians: modernize, fix testing, adopt
Date: Tue, 09 Jul 2024 02:51:06 +0000
Message-ID: <320901.c2216307927@nixpkgs.nixlore.dev>
In-Reply-To: <320901@nixpkgs.nixlore.dev>
References: <320901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320901#issuecomment-2216307927
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pynose` violates the license and will be removed in https://github.com/NixOS/nixpkgs/pull/325669
If you need `nose` for testing, please disable tests in 3.12.
