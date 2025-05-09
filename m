From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Fri, 09 May 2025 14:07:27 +0000
Message-ID: <386857.c2866689101@nixpkgs.nixlore.dev>
In-Reply-To: <386857@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#issuecomment-2866689101
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I applied the patches.
> 
> The next question is: do we want to handle non-NixOS differently from NixOS?
> 
> If we don't, then upstream could remove the NixOS detection logic and we could make the patch be unconditional.

I don't really think so, given the application checks `nixos-version` so all the nixos stuff only runs on the OS, *presumably* if you were to run this package on a non-nixos machine with just the nixos package manager, it would just behave as normal, as it would try to run all the commands as it would on regular non-nixos OSs
