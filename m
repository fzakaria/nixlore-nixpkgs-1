From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pp: 1.2.0 -> 2.0.0
Date: Thu, 26 Sep 2024 08:35:26 +0000
Message-ID: <342319.r2330516791@nixpkgs.nixlore.dev>
In-Reply-To: <342319@nixpkgs.nixlore.dev>
References: <342319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342319#pullrequestreview-2330516791
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There is a breaking change (removal of `of_fmt`) in the changes, but on the other hand no package that depends on this package seems to break. I would love it if @vbgl could review this as well before we merge.

Reviewed-by: ulrikstrid <ulrikstrid@users.noreply.github.com>
