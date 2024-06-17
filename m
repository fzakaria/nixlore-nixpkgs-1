From: "thehabbos007" <thehabbos007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: quote build script output env var
Date: Mon, 17 Jun 2024 07:54:49 +0000
Message-ID: <319782.c2172554616@nixpkgs.nixlore.dev>
In-Reply-To: <319782@nixpkgs.nixlore.dev>
References: <319782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319782#issuecomment-2172554616
X-GitHub-Login: thehabbos007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes Yes, I'll open up a pr soon. I realize we grep for specific values that do not have anything to do with the new `metadata` change. So we should be able to simply adjust the regex
