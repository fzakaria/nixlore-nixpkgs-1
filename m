From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: Fix buffer overflow issue
Date: Sat, 17 May 2025 13:52:28 +0000
Message-ID: <407963.c2888408316@nixpkgs.nixlore.dev>
In-Reply-To: <407963@nixpkgs.nixlore.dev>
References: <407963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407963#issuecomment-2888408316
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just talked about this with @leona-ya, and we concluded that this patch is not needed since `staging` reverted to file 5.45 in https://github.com/NixOS/nixpkgs/pull/407304 due to another regression. I've verified that the current `file` from staging doesn't crash for the problematic files. In case we update to 5.46 instead of waiting for the next major version, we should remember to apply this patch.
