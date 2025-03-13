From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-manual: in document html links broken when reading local
Date: Thu, 13 Mar 2025 07:14:58 +0000
Message-ID: <388528.c2720200046@nixpkgs.nixlore.dev>
In-Reply-To: <388528@nixpkgs.nixlore.dev>
References: <388528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388528#issuecomment-2720200046
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did my bisect with `--first-parent` in order to be able to use the nixpkgs cache. Otherwise one might need to build loads of stuff from commits that hydra did never build.  Could the result be different without `--first-parent`?
