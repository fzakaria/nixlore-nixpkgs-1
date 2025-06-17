From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ardour: 8.11 -> 8.12, use finalAttrs pattern
Date: Tue, 17 Jun 2025 11:56:04 +0000
Message-ID: <416831.c2980087949@nixpkgs.nixlore.dev>
In-Reply-To: <416831@nixpkgs.nixlore.dev>
References: <416831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416831#issuecomment-2980087949
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, apparently nixfmt now also cares about the order of attributes? Well, thanks for splitting it up. Because usually I just add `finalAttrs.` in certain places et voila the migration from `rec` is done... This is much clearer to see what's related and unrelated to the refactor.
