From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixf-diagnose: init at 0.1.2
Date: Tue, 13 May 2025 07:12:41 +0000
Message-ID: <406649.c2875318788@nixpkgs.nixlore.dev>
In-Reply-To: <406649@nixpkgs.nixlore.dev>
References: <406649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406649#issuecomment-2875318788
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Did you mean that I need to modify `nixf-diagnose`, and accept CLI flags to conform [formatters-spec](https://treefmt.com/formatters-spec/)?
> 
> Yes, that would be great.

I understand the point. To verify it works, how can I reproduce the treefmt result in my local nixpkgs clone? I cannot find `treefmt.toml` file in this repo?

> We already run `nixfmt`, `keep-sorted`, `editorconfig-checker` and `actionlint` via treefmt. Some of them are purely formatters, some of them are purely linters, and some are inbetween.

i.e. how to run those checks?
