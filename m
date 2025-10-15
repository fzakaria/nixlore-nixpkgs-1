From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Wed, 15 Oct 2025 13:16:43 +0000
Message-ID: <409348.c3406409692@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-3406409692
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My NixOS updates are atomic and if something like a service restart fails during an update then everything will be rolled back and the issue will happen again during the next update attempt.

The workaround that works for me is rebooting into the next generation or disabling magic rollback in `deploy-rs`.
