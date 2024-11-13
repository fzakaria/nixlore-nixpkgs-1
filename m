From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprog: 1.2 -> 1.3
Date: Wed, 13 Nov 2024 17:12:29 +0000
Message-ID: <355415.c2474246032@nixpkgs.nixlore.dev>
In-Reply-To: <355415@nixpkgs.nixlore.dev>
References: <355415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355415#issuecomment-2474246032
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> flashprog.passthru.tests on x86_64-darwin failed to build:
> 
> ```
> cli_common.c:68:86: error: declaration shadows a variable in the global scope [-Werror,-Wshadow]
> int cli_parse_log_args(struct log_args *const args, const int opt, const char *const optarg)
> ```

I would ignore that issue, and maybe even disable Darwin builds, because there is no way for me to test flashprog on these platforms and I also don't know anyone who could fix the issues.
