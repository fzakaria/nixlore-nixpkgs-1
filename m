From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: fix flaky scripted.dhcpSimple test
Date: Fri, 13 Dec 2024 07:40:41 +0000
Message-ID: <361834.c2540790366@nixpkgs.nixlore.dev>
In-Reply-To: <361834@nixpkgs.nixlore.dev>
References: <361834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361834#issuecomment-2540790366
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The permission errors might be because of https://github.com/NixOS/nixpkgs/pull/336988
Maybe you could try reverting it locally and check if it makes any difference
