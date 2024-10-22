From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 2.22 -> 3.0
Date: Tue, 22 Oct 2024 20:14:14 +0000
Message-ID: <350149.c2430171502@nixpkgs.nixlore.dev>
In-Reply-To: <350149@nixpkgs.nixlore.dev>
References: <350149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350149#issuecomment-2430171502
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `iwd` needs a `staging-next` `ell` version. Otherwise it would go into `master`. Once `staging-next` is merged to `master` `iwd` can be reverted on `master` if problems arise.

But `staging` should be fine a swell. Repointed there instead.
