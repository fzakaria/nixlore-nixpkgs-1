From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Thu, 02 May 2024 00:06:46 +0000
Message-ID: <308348.c2089316489@nixpkgs.nixlore.dev>
In-Reply-To: <308348@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#issuecomment-2089316489
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I understood this, but I trust you you made an effort and reached the correct conclusion. Removing the ruby output is definitely shouldn't be a big deal.

Re-reading this I don't think I made much sense actually. We wouldn't *require* deduplicating them, we'd just be duplicating the ruby bindings across both outputs. But yeah, that sounds good.
