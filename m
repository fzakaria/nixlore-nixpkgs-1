From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: `enableDebug` optional argument to CPython to enable `"--with-pydebug"` during build
Date: Fri, 23 May 2025 00:40:05 +0000
Message-ID: <409943.c2902954095@nixpkgs.nixlore.dev>
In-Reply-To: <409943@nixpkgs.nixlore.dev>
References: <409943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409943#issuecomment-2902954095
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we want to ship debug builds of cpython. If you need those you will need to build them yourselves, since we don't have a production use for these.
