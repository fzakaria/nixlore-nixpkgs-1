From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: set StateDirectory (fixes #265826)
Date: Wed, 29 Nov 2023 04:35:24 +0000
Message-ID: <270811.c1831202630@nixpkgs.nixlore.dev>
In-Reply-To: <270811@nixpkgs.nixlore.dev>
References: <270811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270811#issuecomment-1831202630
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll test out the systemd units with `ReadWritePaths="/var/lib/kea";`
