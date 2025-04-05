From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/gale: can't use it
Date: Sat, 05 Apr 2025 15:55:20 +0000
Message-ID: <396148.c2780869686@nixpkgs.nixlore.dev>
In-Reply-To: <396148@nixpkgs.nixlore.dev>
References: <396148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396148#issuecomment-2780869686
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an nixos problem, not a nixpkgs problem. The problem is nixos doesn't return the `/run` path for applications, you have to set it up manually.
