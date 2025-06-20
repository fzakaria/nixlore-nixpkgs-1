From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add generateHostKeys setting
Date: Fri, 20 Jun 2025 04:50:03 +0000
Message-ID: <418136.c2989786996@nixpkgs.nixlore.dev>
In-Reply-To: <418136@nixpkgs.nixlore.dev>
References: <418136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418136#issuecomment-2989786996
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to chime in, similar to @tomfitzhenry, but my use case is sops-nix. From the README 

> The easiest way to add new machines is by using SSH host keys (this requires OpenSSH to be enabled).

So this would alleviate that need. I do not think that it is a very niche usecase using agenix/sops-nix.
