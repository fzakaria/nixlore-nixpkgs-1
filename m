From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: properly built sharp dependency against system libvips
Date: Thu, 12 Jun 2025 10:44:33 +0000
Message-ID: <415805.c2966106207@nixpkgs.nixlore.dev>
In-Reply-To: <415805@nixpkgs.nixlore.dev>
References: <415805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415805#issuecomment-2966106207
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way I can test this on a "modern" cpu (perhaps using qemu)?

Updated the nixos test to simulate an old CPU, it now fails if sharp is not built against native libvips.
