From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svix-server: 1.13.0 -> 1.28.0
Date: Fri, 09 Aug 2024 05:10:55 +0000
Message-ID: <331866.c2277163897@nixpkgs.nixlore.dev>
In-Reply-To: <331866@nixpkgs.nixlore.dev>
References: <331866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331866#issuecomment-2277163897
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching that @alyssais. It seems the aws-lc-sys crate is failing to build on intel macs, and so I've marked the package as broken for that arch/os combo.
