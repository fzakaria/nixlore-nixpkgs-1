From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpinyin: replace db with kyotocabinet for reproducibility
Date: Tue, 22 Apr 2025 12:29:15 +0000
Message-ID: <398909.c2821176700@nixpkgs.nixlore.dev>
In-Reply-To: <398909@nixpkgs.nixlore.dev>
References: <398909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398909#issuecomment-2821176700
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about building libpinyin with a patched BDB?

that might be an option (some of the research from https://github.com/NixOS/nixpkgs/issues/398375 looks like it'd be relevant). I'm not sure it makes sense to sink time into such an unmaintained component though.
