From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: do not use open-watcom-bin
Date: Thu, 31 Oct 2024 15:06:46 +0000
Message-ID: <352610.r2408243486@nixpkgs.nixlore.dev>
In-Reply-To: <352610@nixpkgs.nixlore.dev>
References: <352610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352610#pullrequestreview-2408243486
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successfully built on `x86_64-linux`, thanks! Having to use pre‐built assembly sources is a bit unfortunate, but better than depending on a non‐Free compiler that we get as a binary blob.

BTW, it seems the `meta.license` is out of date – they’ve moved to GPL 3 with a linking exception for GPL 2 (sadly something we lack an elegant way of representing).

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
