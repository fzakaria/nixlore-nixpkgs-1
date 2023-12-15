From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: never use libpng-apng patch
Date: Fri, 15 Dec 2023 07:42:14 +0000
Message-ID: <274386.c1857418464@nixpkgs.nixlore.dev>
In-Reply-To: <274386@nixpkgs.nixlore.dev>
References: <274386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274386#issuecomment-1857418464
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regressed in 0a05fbb9a0103 

As a nit, I'd rather see a separate top-level attribute for libpng without apng, though that's only partially related to this PR.
