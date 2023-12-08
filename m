From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: v0.0.28 -> v0.0.29
Date: Fri, 08 Dec 2023 14:41:57 +0000
Message-ID: <272322.c1847299257@nixpkgs.nixlore.dev>
In-Reply-To: <272322@nixpkgs.nixlore.dev>
References: <272322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272322#issuecomment-1847299257
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about leaving the broken darwin build and fixing it at another pr (if there's a way), marking it as `broken = stdenv.isDarwin;`.

I fixed it and it now builds in my M1 Pro Macbook. Let's see if it works in OfBorg now.
