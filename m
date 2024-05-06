From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: package k3s-killall script
Date: Mon, 06 May 2024 09:31:58 +0000
Message-ID: <309099.c2095557577@nixpkgs.nixlore.dev>
In-Reply-To: <309099@nixpkgs.nixlore.dev>
References: <309099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309099#issuecomment-2095557577
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scope of this PR is to just package the upstream killall script, only making the required changes so that it works on NixOS the same way it would work in a regular k3s installation.

I don't think it's a big problem to require a manual cleanup after disabling k3s, but maybe this should be discussed in a separate issue.
