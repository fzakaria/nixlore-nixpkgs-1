From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Thu, 29 Aug 2024 05:07:51 +0000
Message-ID: <336454.c2316725641@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2316725641
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, but can we agree for now that following cases should *definitely* not be allowed:

* Using `finalAttrs` in `changelog`, at all.
* Pointing to `https://github.com/<owner>/<repo>/releases/tag/<tag>` instead of `https://github.com/<owner>/<repo>/releases` (the former isn't a full changelog).
