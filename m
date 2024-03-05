From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: partially fix cross-compilation
Date: Tue, 05 Mar 2024 02:04:40 +0000
Message-ID: <288465.c1977814895@nixpkgs.nixlore.dev>
In-Reply-To: <288465@nixpkgs.nixlore.dev>
References: <288465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288465#issuecomment-1977814895
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining it. I'd suggest that new uses of resholve should not be added until cross is fully working. Personally, I'd like #254409 to be reverted, but I guess that's not fair to the people who ran into the issues it fixes.
