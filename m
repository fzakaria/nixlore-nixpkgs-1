From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: more accurate pandoc availability check
Date: Tue, 06 May 2025 10:59:54 +0000
Message-ID: <404599.c2854147850@nixpkgs.nixlore.dev>
In-Reply-To: <404599@nixpkgs.nixlore.dev>
References: <404599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404599#issuecomment-2854147850
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting it is passthru makes me nervous it wouldn't do the right thing in obscure cross situations, much like we have meta.available but know that it's broken and don't use it.
