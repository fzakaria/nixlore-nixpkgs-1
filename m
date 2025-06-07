From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libxml2: bump to tip of 2.14 branch
Date: Sat, 07 Jun 2025 13:12:38 +0000
Message-ID: <414734.c2952481039@nixpkgs.nixlore.dev>
In-Reply-To: <414734@nixpkgs.nixlore.dev>
References: <414734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414734#issuecomment-2952481039
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recording what I said on Matrix: I favour this approach over https://github.com/NixOS/nixpkgs/pull/414722 since shipping an XML data processing issue that silently corrupts things seems quite bad to me. I do not know whether we should eat only the ~73k rebuilds or re‐roll the cycle with e.g. the 9.8 SQLite CVE fix.
