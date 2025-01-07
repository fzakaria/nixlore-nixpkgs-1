From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim hangs on editing cpp header
Date: Tue, 07 Jan 2025 21:32:42 +0000
Message-ID: <371529.c2576260658@nixpkgs.nixlore.dev>
In-Reply-To: <371529@nixpkgs.nixlore.dev>
References: <371529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371529#issuecomment-2576260658
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating locally tree-sitter to `0.24.6` and recompiling neovim with it fixed the issue. I will create a PR to update `tree-sitter`.
