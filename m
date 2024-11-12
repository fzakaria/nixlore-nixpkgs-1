From: "bonsairobo" <bonsairobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot change `database_path` for matrix-conduit service
Date: Tue, 12 Nov 2024 04:12:09 +0000
Message-ID: <355318.c2469554013@nixpkgs.nixlore.dev>
In-Reply-To: <355318@nixpkgs.nixlore.dev>
References: <355318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355318#issuecomment-2469554013
X-GitHub-Login: bonsairobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose another option would be to mount `/var/lib` on the target device. That would solve the problem once for all services that use a state directory.
