From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soju NixOS module should support ACME
Date: Mon, 04 Nov 2024 19:43:50 +0000
Message-ID: <353554.c2455558030@nixpkgs.nixlore.dev>
In-Reply-To: <353554@nixpkgs.nixlore.dev>
References: <353554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353554#issuecomment-2455558030
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would also require changing the group that nginx runs as -- the `services.nginx.group = "acme";` line. Is that still something that's OK to PR without talking to the nginx maintainers?
