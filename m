From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lua51Packages.nfd` is broken
Date: Mon, 11 Mar 2024 16:56:03 +0000
Message-ID: <295022.c1988950925@nixpkgs.nixlore.dev>
In-Reply-To: <295022@nixpkgs.nixlore.dev>
References: <295022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295022#issuecomment-1988950925
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, the version of the nfd package is ncm-1. Is it right? If the upstream is not tagged with appropriate versions, maybe at least use the commit hash as the version; otherwise, users won't get updates without collecting garbage if you never change the version field in nixpkgs.

this only happens if you also never change the src.hash field
