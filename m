From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.71.1 -> 0.71.2
Date: Fri, 31 May 2024 15:31:17 +0000
Message-ID: <316175.r2091137134@nixpkgs.nixlore.dev>
In-Reply-To: <316175@nixpkgs.nixlore.dev>
References: <316175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316175#pullrequestreview-2091137134
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally with `./dnsproxy -u 1.1.1.1 -p 5353 -v` and `dig @127.0.0.1:5353 nixos.org`, seems to work.

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
