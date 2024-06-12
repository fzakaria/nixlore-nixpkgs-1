From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add overridden versions of ollama to `all-packages.nix`
Date: Wed, 12 Jun 2024 14:22:55 +0000
Message-ID: <319205.c2163147494@nixpkgs.nixlore.dev>
In-Reply-To: <319205@nixpkgs.nixlore.dev>
References: <319205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319205#issuecomment-2163147494
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not trying to build.  It's just that some kinds of evaluation errors are hard errors, and in this case evaluation on non-linux does run into them.
