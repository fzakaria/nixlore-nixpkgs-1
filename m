From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Tue, 30 Jul 2024 14:50:55 +0000
Message-ID: <287852.c2258545601@nixpkgs.nixlore.dev>
In-Reply-To: <287852@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#issuecomment-2258545601
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it can be ignored this time. The `@args` syntax may need some fine-grained logic to judge. If you don't want to see the CI failure, add `[skip treewide]` to your PR title, but this will also skip formatting check so you should have your PR formatted first
