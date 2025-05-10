From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: missing standard library documentation
Date: Sat, 10 May 2025 20:25:58 +0000
Message-ID: <405914.c2869141850@nixpkgs.nixlore.dev>
In-Reply-To: <405914@nixpkgs.nixlore.dev>
References: <405914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405914#issuecomment-2869141850
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected the missing std documentation to https://github.com/NixOS/nixpkgs/pull/382166 (not the 1.85.0 update). @niklaskorz could you have a look? Wondering if something has gone wrong with your patch — is it now not generating the std documentation at all, rather than just skipping it for no_std targets?
