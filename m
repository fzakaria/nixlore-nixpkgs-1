From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Wed, 18 Jun 2025 14:29:23 +0000
Message-ID: <416177.c2984454555@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2984454555
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce it with `nix build github:NixOS/nixpkgs?ref=pull/416177/merge#deno`, but doesn't happen with `nix build github:NixOS/nixpkgs?ref=pull/416177/head#deno`, meaning that some PR was merged in the meantime that breaks this...
