From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xen: fix spurious ShellCheck warning
Date: Sat, 21 Sep 2024 16:59:07 +0000
Message-ID: <343528.c2365253082@nixpkgs.nixlore.dev>
In-Reply-To: <343528@nixpkgs.nixlore.dev>
References: <343528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343528#issuecomment-2365253082
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`writeShellApplication` has a `excludeShellChecks` attribute. Using it does make the script pass the checks on my machines.
