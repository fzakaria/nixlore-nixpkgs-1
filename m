From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Wed, 31 Jan 2024 18:11:10 +0000
Message-ID: <271885.c1919645994@nixpkgs.nixlore.dev>
In-Reply-To: <271885@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#issuecomment-1919645994
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux  ofborg error seems to happen in `python311Packages.celery`, but hydra is green https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python311Packages.celery.x86_64-linux, and my nixpkgs-review on x86_64-linux was good. 
The aarch64-linux ofborg is also good and darwin is not supported.

LGTM
