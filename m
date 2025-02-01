From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sso-util: builds on darwin
Date: Sat, 01 Feb 2025 16:08:51 +0000
Message-ID: <377979.c2629009760@nixpkgs.nixlore.dev>
In-Reply-To: <377979@nixpkgs.nixlore.dev>
References: <377979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377979#issuecomment-2629009760
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wouldn't it be a good idea to just replace `++ [ "aarch64-darwin" ];` by `++ lib.platforms.darwin;` ?

I don't have an Intel Mac to test, but I'd assume it works the same. I'll change it!
