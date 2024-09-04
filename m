From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: inherit enableParallelBuilding
Date: Wed, 04 Sep 2024 00:04:40 +0000
Message-ID: <339335.r2278705382@nixpkgs.nixlore.dev>
In-Reply-To: <339335@nixpkgs.nixlore.dev>
References: <339335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339335#pullrequestreview-2278705382
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good find.  Most of `@args` is a bit of a mess.  There are a lot of unused default values, as well as things that should be stripped before stdenv.  At least it looks like the rest of the default values are all null/false/[].

Cc: @NixOS/dotnet

Reviewed-by: corngood <corngood@users.noreply.github.com>
