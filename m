From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jaxlib: fetchAttrs reproducibility
Date: Thu, 22 Aug 2024 12:40:22 +0000
Message-ID: <323681.c2304571715@nixpkgs.nixlore.dev>
In-Reply-To: <323681@nixpkgs.nixlore.dev>
References: <323681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323681#issuecomment-2304571715
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is hash mismatch of the fixed-output derivation, I believe.
