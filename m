From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessive CPU/Memory utilization evaluating cross-compiled packages causing OOMs during evaluation
Date: Mon, 30 Sep 2024 16:35:01 +0000
Message-ID: <338231.c2383673647@nixpkgs.nixlore.dev>
In-Reply-To: <338231@nixpkgs.nixlore.dev>
References: <338231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338231#issuecomment-2383673647
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But doesn't that break cross?

If the interpreter is overridden, yes. But normally that's not the case?
