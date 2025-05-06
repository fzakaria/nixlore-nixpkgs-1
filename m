From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 06 May 2025 12:07:52 +0000
Message-ID: <401807.c2854333067@nixpkgs.nixlore.dev>
In-Reply-To: <401807@nixpkgs.nixlore.dev>
References: <401807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807#issuecomment-2854333067
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some obscure reason, the build worked on a 12C/24T Ryzen system.
> 
> It failed on a 64C/128T Threadripper system and on a 80C Ampere builder.
> 
> Maybe the compilation is just flaky...

We can consider to cap the number of parallel jobs. I saw similar issues earlier - if your system has many physical cores, there are many parallel builds and you run out of RAM.
