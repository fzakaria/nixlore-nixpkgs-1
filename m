From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: seaf-server installing unstable branch fails (Unsupported upgrade)
Date: Fri, 22 Nov 2024 19:47:09 +0000
Message-ID: <352657.c2494664074@nixpkgs.nixlore.dev>
In-Reply-To: <352657@nixpkgs.nixlore.dev>
References: <352657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352657#issuecomment-2494664074
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing there, so: can you see if the initial logs for the password creation are present in `journalctl --unit seahub.service`? It should be present under the list of migrations applied.
