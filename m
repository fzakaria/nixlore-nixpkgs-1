From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: search for fonts in NixOS-specific paths
Date: Tue, 04 Jun 2024 13:26:11 +0000
Message-ID: <315048.c2147534610@nixpkgs.nixlore.dev>
In-Reply-To: <315048@nixpkgs.nixlore.dev>
References: <315048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315048#issuecomment-2147534610
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/LadybirdWebBrowser/ladybird/pull/31 will fix this properly, then we can remove the patch that hardcodes the nixos font directory
