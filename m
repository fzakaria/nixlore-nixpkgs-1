From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.11] perl: apply patch for CVE-2025-40909
Date: Fri, 30 May 2025 10:54:00 +0000
Message-ID: <412295.c2922016699@nixpkgs.nixlore.dev>
In-Reply-To: <412295@nixpkgs.nixlore.dev>
References: <412295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412295#issuecomment-2922016699
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @wolfgangwalther for the cherry-pick error. Same for #412296. Also tried a restart, but didn't fix that one. I guess this is because the original PR targeted `staging`, not `master`. IMO `staging` and `staging-next` are also valid sources for backports to stable `staging`
