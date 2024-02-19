From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor icu and init 74.2
Date: Mon, 19 Feb 2024 16:54:25 +0000
Message-ID: <289814.c1952874986@nixpkgs.nixlore.dev>
In-Reply-To: <289814@nixpkgs.nixlore.dev>
References: <289814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289814#issuecomment-1952874986
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, why a zero-preexisting-package-rebuild single-addition PR is towards staging? You didn't believe you would succeed to maintain the output paths?

(I hoped to get ofBorg checks on Darwin but apparently parts of staging are broken there)

(If you retarget, draft the PR before and re-ready it afterwards, to avoid triggering CODEOWNER notifications for the difference between staging and master)
