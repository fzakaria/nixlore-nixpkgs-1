From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.Rhisat2: fix build
Date: Fri, 12 Apr 2024 22:13:08 +0000
Message-ID: <302192.c2052627022@nixpkgs.nixlore.dev>
In-Reply-To: <302192@nixpkgs.nixlore.dev>
References: <302192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302192#issuecomment-2052627022
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be better to backport the patch, you're essentially recreating it in your nix expression.
