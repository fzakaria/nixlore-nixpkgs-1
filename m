From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: fix building on aarch64-linux
Date: Thu, 01 May 2025 20:36:09 +0000
Message-ID: <403424.c2845718570@nixpkgs.nixlore.dev>
In-Reply-To: <403424@nixpkgs.nixlore.dev>
References: <403424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403424#issuecomment-2845718570
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, older versions still need it but newer versions being built on aarch64 also need those flags. Hence the `||` so it's "if it's older than 1.11" or "we're building on Arm".
