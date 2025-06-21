From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Sat, 21 Jun 2025 07:44:16 +0000
Message-ID: <418499.c2993437365@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#issuecomment-2993437365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You can pin raysession to python312Packages instead.
> 
> A clarification: `cgitb` was a standard python module but it got deprecated and removed in python 3.13 (hence the failure).

So another thing that would be solved by using `python312Packages`.
There's no reason to drop raysession.
