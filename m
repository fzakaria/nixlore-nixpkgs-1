From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: add support for dnstap
Date: Tue, 24 Sep 2024 14:29:11 +0000
Message-ID: <344150.c2371467062@nixpkgs.nixlore.dev>
In-Reply-To: <344150@nixpkgs.nixlore.dev>
References: <344150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344150#issuecomment-2371467062
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS module / normal config already supported this, it only missed the binary code for it.  I haven't looked at whether we have some NixOS modules that can consume a dnstap socket already :-)
