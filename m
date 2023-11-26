From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx: wrap like sway
Date: Sun, 26 Nov 2023 18:31:36 +0000
Message-ID: <270013.c1826863215@nixpkgs.nixlore.dev>
In-Reply-To: <270013@nixpkgs.nixlore.dev>
References: <270013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270013#issuecomment-1826863215
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also blocks Hydra's eval.  Consequently things don't build and `nixos-unstable` channel won't advance.
