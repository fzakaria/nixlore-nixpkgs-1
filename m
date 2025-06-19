From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdePackages: unpropagate qttools
Date: Thu, 19 Jun 2025 14:39:33 +0000
Message-ID: <418164.c2988341384@nixpkgs.nixlore.dev>
In-Reply-To: <418164@nixpkgs.nixlore.dev>
References: <418164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418164#issuecomment-2988341384
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why labels, for reference: this should get the huge `clang_19.cc.lib` out of our graphical ISO.  This bloat even shot over our infra's current limits.
