From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Mon, 03 Jun 2024 06:35:24 +0000
Message-ID: <286124.c2144385381@nixpkgs.nixlore.dev>
In-Reply-To: <286124@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#issuecomment-2144385381
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner https://patch-diff.githubusercontent.com/raw/martanne/abduco/pull/22.patch

Code looks like it just adds priority fallbacks to XDG spec. Would you have access to the XDG vars if started as a user process instead of a system process? Where did you expect it to be, `$HOME` wouldn’t make sense not as a user… fall back to `/tmp`?
