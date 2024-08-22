From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMozillaMach: prune patches, support rust-cbindgen 0.27, backport fix for explicity sync on nvidia gpus
Date: Thu, 22 Aug 2024 19:38:59 +0000
Message-ID: <336204.c2305497482@nixpkgs.nixlore.dev>
In-Reply-To: <336204@nixpkgs.nixlore.dev>
References: <336204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336204#issuecomment-2305497482
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that there is a 128 esr release, so that's nice.

> [...] we're about to yank this version sooner rather than later [...]

That also means that this statement is false, the patches will have to be kept for the esr version.
