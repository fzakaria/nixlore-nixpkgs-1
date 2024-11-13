From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-cli: fix hash
Date: Wed, 13 Nov 2024 08:51:19 +0000
Message-ID: <355610.c2472874263@nixpkgs.nixlore.dev>
In-Reply-To: <355610@nixpkgs.nixlore.dev>
References: <355610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355610#issuecomment-2472874263
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This feels wrong? We're not even getting a full git checkout here, just a tarball. Have you confirmed that this is the issue?

The github api does this with tarballs. Gitea as well. This is a known issue. Also see https://github.com/NixOS/nix/pull/11467
