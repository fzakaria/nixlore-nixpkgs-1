From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: fix pure eval by setting system to null
Date: Mon, 05 May 2025 05:55:16 +0000
Message-ID: <404284.c2849980534@nixpkgs.nixlore.dev>
In-Reply-To: <404284@nixpkgs.nixlore.dev>
References: <404284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404284#issuecomment-2849980534
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Np, I got things covered here. I grepped for whatever uses `eval-config.nix` and added `system = null`.
