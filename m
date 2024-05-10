From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop settings missing in vesktop menu
Date: Fri, 10 May 2024 22:18:43 +0000
Message-ID: <310227.c2105337189@nixpkgs.nixlore.dev>
In-Reply-To: <310227@nixpkgs.nixlore.dev>
References: <310227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310227#issuecomment-2105337189
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is definitely an issue with the nixpkgs ("system") version of vencord being outdated then

maybe we should set `withSystemVencord` to `false` by default? it would technically add some wasted space for users that have both discord installed with the vencord override *and* vesktop, but it can avoid issues like this
