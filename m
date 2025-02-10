From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndpi: 4.10 -> 4.12
Date: Mon, 10 Feb 2025 11:55:47 +0000
Message-ID: <366160.c2647772579@nixpkgs.nixlore.dev>
In-Reply-To: <366160@nixpkgs.nixlore.dev>
References: <366160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366160#issuecomment-2647772579
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
> 
>  ntopng
>
> ✅ 1 package built:
>
>    ndpi


@ck3d: Unfortunately, the only effect this PR had was [breaking ntopng](https://github.com/NixOS/nixpkgs/issues/380866).
