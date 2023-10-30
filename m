From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: fix issues with package
Date: Mon, 30 Oct 2023 22:47:32 +0000
Message-ID: <264411.c1786165795@nixpkgs.nixlore.dev>
In-Reply-To: <264411@nixpkgs.nixlore.dev>
References: <264411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264411#issuecomment-1786165795
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nominatim needs to be built with the same postgres version it will run on.

I think this is only true when using the legacy (non-ICU) tokenizer?
I don't mind the change tbh, I only use the ICU tokenizer :slightly_smiling_face:
