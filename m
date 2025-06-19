From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add generateHostKeys setting
Date: Thu, 19 Jun 2025 13:57:37 +0000
Message-ID: <418136.c2988200198@nixpkgs.nixlore.dev>
In-Reply-To: <418136@nixpkgs.nixlore.dev>
References: <418136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418136#issuecomment-2988200198
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A usecase I once had was to use agenix (which relies on host SSH keys) on machines that didn't have SSH running.

That said, it's niche usecase and perhaps not worth complicating `services.openssh`. Could this usecase be served with another module `security.hostKeys.ssh.enable` (or some such)?
