From: "loqusion" <loqusion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typst: datetime.today() always return 1980-01-01
Date: Thu, 27 Nov 2025 18:38:50 +0000
Message-ID: <374125.c3587009776@nixpkgs.nixlore.dev>
In-Reply-To: <374125@nixpkgs.nixlore.dev>
References: <374125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374125#issuecomment-3587009776
X-GitHub-Login: loqusion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit late now, but [Typix](https://github.com/loqusion/typix) automatically unsets `SOURCE_DATE_EPOCH` as of [0.2.0](https://github.com/loqusion/typix/releases/tag/0.2.0), meaning `datetime.today()` works out of the box.
