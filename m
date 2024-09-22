From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris fails to start Steam
Date: Sun, 22 Sep 2024 08:23:59 +0000
Message-ID: <342090.c2366020190@nixpkgs.nixlore.dev>
In-Reply-To: <342090@nixpkgs.nixlore.dev>
References: <342090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342090#issuecomment-2366020190
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please find a revision that still works and do a `git bisect --first-parent` with it as the good commit and the current master as the bad commit.
