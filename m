From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spade: init at 0.5.0
Date: Tue, 28 Nov 2023 18:53:04 +0000
Message-ID: <270468.c1830483970@nixpkgs.nixlore.dev>
In-Reply-To: <270468@nixpkgs.nixlore.dev>
References: <270468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270468#issuecomment-1830483970
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this intended to work on darwin? Ofborg build seems to fail: https://github.com/NixOS/nixpkgs/pull/270468/checks?check_run_id=19078278027
If not, you should set `meta.platforms`.
