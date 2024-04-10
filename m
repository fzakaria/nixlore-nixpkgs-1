From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.FLAMES: fix build
Date: Wed, 10 Apr 2024 23:26:31 +0000
Message-ID: <303210.c2048594946@nixpkgs.nixlore.dev>
In-Reply-To: <303210@nixpkgs.nixlore.dev>
References: <303210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303210#issuecomment-2048594946
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why package name is in uppercase? Shouldn't it be lowercase? What are the consequences of having it in lowercase?

It's uppercase because that's how it's registered in CRAN. Renaming CRAN packages would lead to a lot of confusion and difficulty.
