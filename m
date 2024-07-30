From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "libreoffice: Add meta.mainProgram"
Date: Tue, 30 Jul 2024 19:37:54 +0000
Message-ID: <331143.c2259073494@nixpkgs.nixlore.dev>
In-Reply-To: <331143@nixpkgs.nixlore.dev>
References: <331143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331143#issuecomment-2259073494
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no _single_ primary function or purpose of the package, mainProgram is not appropriate. Users may just want to run the spreadsheet program and not be concerned about the rest, for example, whether from the shell or in scripts.

CC'ing @Atemu since we discussed this on the original PR #281490
