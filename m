From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installShellFiles: add support for additional shells in `installShellCompletion`
Date: Sat, 05 Apr 2025 21:58:24 +0000
Message-ID: <384084.c2781108648@nixpkgs.nixlore.dev>
In-Reply-To: <384084@nixpkgs.nixlore.dev>
References: <384084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384084#issuecomment-2781108648
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

powershell: https://github.com/PowerShell/PowerShell/issues/17582

There's no standard dir, though https://github.com/PowerShell/UnixCompleters could be used to reuse zsh/bash completions. I don't use powershell but if that works then ps could be removed from the list.
