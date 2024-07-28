From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] speechd: introduce minimal variant, use it everywhere, inject big variant impurely
Date: Sun, 28 Jul 2024 11:36:09 +0000
Message-ID: <329658.c2254485632@nixpkgs.nixlore.dev>
In-Reply-To: <329658@nixpkgs.nixlore.dev>
References: <329658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329658#issuecomment-2254485632
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, OK.  BTW, another way of saving space would be to default to English only (and perhaps just a single voice) unless you override your `i18n.supportedLocales` or something.  That looks like ~7 MB only.
