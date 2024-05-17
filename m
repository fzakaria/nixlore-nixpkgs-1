From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Fri, 17 May 2024 06:31:21 +0000
Message-ID: <286380.c2116848002@nixpkgs.nixlore.dev>
In-Reply-To: <286380@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#issuecomment-2116848002
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that works. But is there an alternative for `src = builtins.elemAt srcs 1;`? This just feels weird.

I'm guessing `sourceRoot` but not sure how to use it here.
