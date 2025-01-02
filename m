From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix clang-19 build
Date: Thu, 02 Jan 2025 12:25:00 +0000
Message-ID: <370176.c2567698314@nixpkgs.nixlore.dev>
In-Reply-To: <370176@nixpkgs.nixlore.dev>
References: <370176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370176#issuecomment-2567698314
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it needs to be set conditionally, leaving all is fine. Do you know if the third one is needed, given the second?
> 
> Thanks so much for the workaround and for the upstream MR!

`-D_LIBCPP___FWD_COMPLEX_H` is required to build. `-D_LIBCPP_COMPLEX` could be dropped but seems fine to leave it in for safety.
