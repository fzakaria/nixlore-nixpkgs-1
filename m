From: "nicolasdumitru" <nicolasdumitru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.kernels.linux_6_14: wifi (hospot) connections fail
Date: Sat, 24 May 2025 08:35:52 +0000
Message-ID: <409858.c2906632948@nixpkgs.nixlore.dev>
In-Reply-To: <409858@nixpkgs.nixlore.dev>
References: <409858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409858#issuecomment-2906632948
X-GitHub-Login: nicolasdumitru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am positive I was running 6.14.8. I checked by running `uname`. I am not exactly familiar with kernel development, but my wild guess is that there is some kind of memory corruption going on and since it's happening in the kernel, the kernel itself can't really fix it, so it has weird side effects. I am led to believe this because this kind of graphics issue only happens after wifi stops working. I actually managed to reproduce the issue again while writing this comment, on 6.14.7 I believe, but I'm not sure this time.
