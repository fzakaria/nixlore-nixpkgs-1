From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-cli: install shell completion
Date: Tue, 05 Mar 2024 21:30:42 +0000
Message-ID: <292467.c1979669066@nixpkgs.nixlore.dev>
In-Reply-To: <292467@nixpkgs.nixlore.dev>
References: <292467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292467#issuecomment-1979669066
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the Zsh `bashcompinit` be left to the user to enable, if they want to make use of it? It should still pick up the bash completion file when enabled IIUC.
