From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with `security.enableWrappers = false`
Date: Wed, 01 Jan 2025 06:16:59 +0000
Message-ID: <369441.c2566868164@nixpkgs.nixlore.dev>
In-Reply-To: <369441@nixpkgs.nixlore.dev>
References: <369441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369441#issuecomment-2566868164
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `pam`-less systems the lockscreen itself would have to be SUID-marked to work.
