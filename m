From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: 2.39-52 -> 2.40-36
Date: Mon, 16 Sep 2024 07:34:39 +0000
Message-ID: <342073.c2352201993@nixpkgs.nixlore.dev>
In-Reply-To: <342073@nixpkgs.nixlore.dev>
References: <342073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342073#issuecomment-2352201993
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat IIRC we had that in the past and it made it harder to pin down regressions on -next, so this should wait.

That said, is it possible to get a Hydra jobset to build x86_64-linux (and probably aarch64-linux) once to make sure there are no obvious regressions?
