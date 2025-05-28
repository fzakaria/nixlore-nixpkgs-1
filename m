From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: fix symlink
Date: Wed, 28 May 2025 13:28:02 +0000
Message-ID: <407382.c2916357026@nixpkgs.nixlore.dev>
In-Reply-To: <407382@nixpkgs.nixlore.dev>
References: <407382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407382#issuecomment-2916357026
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you get an error message from `systemd-tmpfiles-setup.service`?

I believe it doesn't recreate the symbolic link because it's already present in memory.
And this therefore implies no configuration changes once it's applied once.
