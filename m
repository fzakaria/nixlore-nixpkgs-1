From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl-language-server: init 0.11.2
Date: Fri, 25 Apr 2025 12:48:40 +0000
Message-ID: <401491.c2830340117@nixpkgs.nixlore.dev>
In-Reply-To: <401491@nixpkgs.nixlore.dev>
References: <401491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401491#issuecomment-2830340117
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj here is the reason: 

I have access to those logs. I believe the issue is IFD which is disabled.

A solution:
https://github.com/kcl-lang/kcl/issues/1169#issuecomment-2829666419
