From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.3.7 -> 2.4.1; adopt orphaned package
Date: Tue, 05 Mar 2024 22:30:41 +0000
Message-ID: <292672.c1979746935@nixpkgs.nixlore.dev>
In-Reply-To: <292672@nixpkgs.nixlore.dev>
References: <292672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292672#issuecomment-1979746935
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yassineibr thanks; I added `openssl` and it resolved my issue so I went ahead and included that one in the latest commit since the `_legacy` variant sounds like it might get fully deprecated at some point :+1:
