From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build on Darwin
Date: Sun, 09 Jun 2024 13:46:28 +0000
Message-ID: <317928.c2156613390@nixpkgs.nixlore.dev>
In-Reply-To: <317928@nixpkgs.nixlore.dev>
References: <317928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317928#issuecomment-2156613390
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin something's pulling intel-rt which fails (we don't seem to be doing that explicitly):
https://hydra.nixos.org/build/262580565/nixlog/1/tail

EDIT: hack-addressed by PR  #319108
