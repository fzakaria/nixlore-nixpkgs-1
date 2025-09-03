From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpinyin: replace db with kyotocabinet for reproducibility
Date: Wed, 03 Sep 2025 07:14:57 +0000
Message-ID: <398909.c3247983137@nixpkgs.nixlore.dev>
In-Reply-To: <398909@nixpkgs.nixlore.dev>
References: <398909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398909#issuecomment-3247983137
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't use ibus-libpinyin for years and when I test it now I find that it can't remember the words learned from the user input. Not sure if it was broken since years ago. Since this function doesn't work then we don't need to migrate anything.

Hmm, that's unfortunate, but would of course make things much easier... I guess we could ask on Discourse or Matrix if anyone is successfully using this feature? Or are you confident it's broken and OK to merge this as maintainer of the component?
