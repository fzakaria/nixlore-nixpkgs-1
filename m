From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flatpak: adopt; modernize
Date: Tue, 11 Jun 2024 23:43:01 +0000
Message-ID: <319161.c2161786452@nixpkgs.nixlore.dev>
In-Reply-To: <319161@nixpkgs.nixlore.dev>
References: <319161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319161#issuecomment-2161786452
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the pkgs/by-name check seems to be a false positive. `flatpak.tests.validate-icon` runs as expected
