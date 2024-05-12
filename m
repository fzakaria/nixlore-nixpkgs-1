From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale - combining binaries breaks `tailscale ssh`
Date: Sun, 12 May 2024 15:50:04 +0000
Message-ID: <310950.c2106297007@nixpkgs.nixlore.dev>
In-Reply-To: <310950@nixpkgs.nixlore.dev>
References: <310950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310950#issuecomment-2106297007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug is here https://github.com/tailscale/tailscale/blob/main/cmd/tailscale/cli/ssh.go#L119

I am going to create a PR and apply a patch to fix this.
