From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch.tests: MPS tests for darwin
Date: Thu, 12 Nov 2026 18:54:14 +0000
Message-ID: <351782.c6832943020@nixpkgs.nixlore.dev>
In-Reply-To: <351782@nixpkgs.nixlore.dev>
References: <351782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351782#issuecomment-6832943020
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `sandbox = true` then it will just report that torch was built with MPS enabled but that no Metal devices are available, without failing
