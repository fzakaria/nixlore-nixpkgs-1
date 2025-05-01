From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix checks by limiting build cores
Date: Thu, 01 May 2025 15:41:45 +0000
Message-ID: <403237.c2845095317@nixpkgs.nixlore.dev>
In-Reply-To: <403237@nixpkgs.nixlore.dev>
References: <403237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403237#issuecomment-2845095317
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has consistently been a stinker for me when I try to use content addressed derivations for everything — any ideas on what’s causing the failure?
IIRC last I tried I was able to reliably get failures from a small number of tests on an i9-13900k and a Ryzen 9 7950X3D when using all available cores.
