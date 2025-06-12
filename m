From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 15.61.3 -> 15.66.5
Date: Thu, 12 Jun 2025 15:32:59 +0000
Message-ID: <416153.c2967317615@nixpkgs.nixlore.dev>
In-Reply-To: <416153@nixpkgs.nixlore.dev>
References: <416153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416153#issuecomment-2967317615
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also want to backport to 24.11

This necessitates a backport of #377171 beforehand. Either the label is added there (which I could do for you) or you create a manual backport PR for 24.11. Of course we are nearing the EOL, but from your descriptions this is a valid reason to still do it.
