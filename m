From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.nginx: fix build
Date: Thu, 23 May 2024 06:51:08 +0000
Message-ID: <313836.r2073008733@nixpkgs.nixlore.dev>
In-Reply-To: <313836@nixpkgs.nixlore.dev>
References: <313836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313836#pullrequestreview-2073008733
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We should strongly consider just ditching these compatibility headers and fixing stuff properly upstream, because I have a feeling they cause more build failures (like this one) than they prevent.

But let's worry about that after #229439.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
