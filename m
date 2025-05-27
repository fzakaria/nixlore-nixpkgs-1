From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python311Packages.weasyprint: Fatal Python error: Segmentation fault on aarch64-darwin
Date: Tue, 27 May 2025 07:51:38 +0000
Message-ID: <406614.c2911530207@nixpkgs.nixlore.dev>
In-Reply-To: <406614@nixpkgs.nixlore.dev>
References: <406614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406614#issuecomment-2911530207
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same here. This is blocking on packaging render50 for me on Darwin https://github.com/cs50/render50

This should be fixed on staging (#406734). You need to build harfbuzz with withCoreText=true.
