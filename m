From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-dispatcher: fix runtime failure on startup
Date: Sun, 05 May 2024 19:31:05 +0000
Message-ID: <309315.c2094921920@nixpkgs.nixlore.dev>
In-Reply-To: <309315@nixpkgs.nixlore.dev>
References: <309315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309315#issuecomment-2094921920
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens immediately on startup. Simplest reproducer is `nix run github:nixos/nixpkgs?ref=master#networkd-dispatcher`
