From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.74.0 -> 1.75.0
Date: Thu, 23 May 2024 04:58:53 +0000
Message-ID: <313125.c2126235125@nixpkgs.nixlore.dev>
In-Reply-To: <313125@nixpkgs.nixlore.dev>
References: <313125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313125#issuecomment-2126235125
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI it looks like this update causes some kind of build issues on *-darwin:
https://hydra.nixos.org/eval/1806457?filter=circt
