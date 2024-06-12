From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix warnings blocking CI
Date: Wed, 12 Jun 2024 14:26:17 +0000
Message-ID: <319330.c2163155850@nixpkgs.nixlore.dev>
In-Reply-To: <319330@nixpkgs.nixlore.dev>
References: <319330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319330#issuecomment-2163155850
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If meta.platforms is set up, it shouldn't successfully evaluate on other platforms by default.  So I assume that's good enough and you don't need such an explicit additional warning.
