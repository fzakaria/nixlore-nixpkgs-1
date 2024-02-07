From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mkdocs-git-revision-date-localized-plugin: 1.2.0 -> 1.2.1
Date: Wed, 07 Feb 2024 22:19:46 +0000
Message-ID: <265923.c1933032091@nixpkgs.nixlore.dev>
In-Reply-To: <265923@nixpkgs.nixlore.dev>
References: <265923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265923#issuecomment-1933032091
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this broke the build ref: https://github.com/timvink/mkdocs-git-revision-date-localized-plugin/commit/f11450f8ca0b0d0867f00ce2c2f391f2957ddc76 see also https://github.com/NixOS/nixpkgs/pull/287073 though I can't reproduce the failure using nixpkgs@7b59855 ... anyway #287073 fixes it for me :smile:
