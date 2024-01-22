From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Mon, 22 Jan 2024 15:27:59 +0000
Message-ID: <282034.c1904244354@nixpkgs.nixlore.dev>
In-Reply-To: <282034@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#issuecomment-1904244354
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: In the container use case, will you need the $pmix/bin directory? Is having pmix and pmix-libs instead of pmix and pmix-dev an option?

Further splitting of pmix/bin will only save 96K. That may not be worth the effort IMHO.
