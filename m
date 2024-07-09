From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Tue, 09 Jul 2024 19:39:03 +0000
Message-ID: <325673.c2218505316@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2218505316
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please run `coredumpctl` and do `coredumpctl info` on the relevant pid?, then paste the dump here?

Look at the commands I run in here https://github.com/OpenMathLib/OpenBLAS/issues/4766#issuecomment-2196506212 and try to do the same?
