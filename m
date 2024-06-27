From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.80.2 -> 2.80.3
Date: Thu, 27 Jun 2024 18:37:13 +0000
Message-ID: <321913.c2195438495@nixpkgs.nixlore.dev>
In-Reply-To: <321913@nixpkgs.nixlore.dev>
References: <321913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321913#issuecomment-2195438495
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update causes aarch64-darwin failure (confirmed by reverting locally).
Log: https://hydra.nixos.org/build/264536642/nixlog/1/tail
