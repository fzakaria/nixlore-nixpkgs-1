From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.5.7 -> 0.6.0
Date: Sat, 14 Dec 2024 13:31:56 +0000
Message-ID: <363956.c2543111440@nixpkgs.nixlore.dev>
In-Reply-To: <363956@nixpkgs.nixlore.dev>
References: <363956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363956#issuecomment-2543111440
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xanderio The overall CLI interface hasn't changed much, but there are some breaking changes around options that I can see. e.g. `--platform fullstack` in v0.5.7 has been changed to `--fullstack`. So I wouldn't backport.
