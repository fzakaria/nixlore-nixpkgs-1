From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.plotly: 5.23.0 -> 5.24.0 and some TLC
Date: Wed, 09 Oct 2024 18:37:02 +0000
Message-ID: <341141.c2403019607@nixpkgs.nixlore.dev>
In-Reply-To: <341141@nixpkgs.nixlore.dev>
References: <341141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341141#issuecomment-2403019607
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please review https://github.com/NixOS/nixpkgs/pull/347567

> I enabled checkPhase for the pythonImportsCheckHook, but I'll apply your diff and test it out.

pythonImportsCheckHook is gated by doInstallCheck. :)
