From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] bundler: 2.5.22 -> 2.6.2
Date: Fri, 14 Feb 2025 11:16:00 +0000
Message-ID: <377415.c2659024001@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415#issuecomment-2659024001
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this breaks `nixosTests.gitlab`
> 
> something like this will do #356159

blocking updates is IMHO not the way to go, you should resolve the root cause in gitlab code: https://github.com/NixOS/nixpkgs/issues/353632#issuecomment-2478696831
