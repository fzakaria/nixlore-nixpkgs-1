From: "Informatic" <Informatic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: do not limit credentials functionality to DNS/S3 config
Date: Sun, 13 Oct 2024 20:37:06 +0000
Message-ID: <348344.c2409116780@nixpkgs.nixlore.dev>
In-Reply-To: <348344@nixpkgs.nixlore.dev>
References: <348344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348344#issuecomment-2409116780
X-GitHub-Login: Informatic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this worth mentioning in release notes? This should only affect cases where someone set `credentialFiles`/`environmentFile` on non-DNS/S3 configuration. (which was just ignored without any warnings until now)
