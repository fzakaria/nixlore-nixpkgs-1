From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Fri, 22 Nov 2024 17:00:50 +0000
Message-ID: <336454.c2494284274@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2494284274
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this problem manifests differently depending on where exactly the changelog is sourced from. If it's a `CHANGELOG.md/rst/txt/whatever` that keeps a list of all previous changes, then I think it's perfectly reasonable to pin the version as it would not have any unreleased/unpackaged changes that would confuse any end user. But if it's just a link to a tag, then I can see the argument that it would be less useful — however, maybe then it's just not worth it to even have a changelog in that case
