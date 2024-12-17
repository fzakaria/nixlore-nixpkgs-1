From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils ping concurrent usage gives DUP! errors
Date: Tue, 17 Dec 2024 16:17:00 +0000
Message-ID: <331182.c2548919396@nixpkgs.nixlore.dev>
In-Reply-To: <331182@nixpkgs.nixlore.dev>
References: <331182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331182#issuecomment-2548919396
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue.

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/djws0nzaa2g7xz9iv90ja8yxqddm37yy-source`
