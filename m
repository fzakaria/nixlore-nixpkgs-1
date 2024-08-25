From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: fix darwin build
Date: Sun, 25 Aug 2024 00:05:59 +0000
Message-ID: <336803.c2308581941@nixpkgs.nixlore.dev>
In-Reply-To: <336803@nixpkgs.nixlore.dev>
References: <336803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336803#issuecomment-2308581941
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this really needed? It seems the build doesn't fail on hydra: https://hydra.nixos.org/job/nixpkgs/trunk/mkpasswd.aarch64-darwin
