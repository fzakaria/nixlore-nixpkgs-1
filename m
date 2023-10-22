From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: vendor esbuild
Date: Sun, 22 Oct 2023 16:45:28 +0000
Message-ID: <261568.c1774141021@nixpkgs.nixlore.dev>
In-Reply-To: <261568@nixpkgs.nixlore.dev>
References: <261568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261568#issuecomment-1774141021
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think in this case following the lockfile would be better just for simplicity sake and it would also be easier for us to expand platform support in the future (with stuff like darwin for example)
