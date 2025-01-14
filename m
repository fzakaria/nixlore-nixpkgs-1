From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciftilib: unbreak by pinning boost
Date: Tue, 14 Jan 2025 15:11:49 +0000
Message-ID: <372788.c2590189750@nixpkgs.nixlore.dev>
In-Reply-To: <372788@nixpkgs.nixlore.dev>
References: <372788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372788#issuecomment-2590189750
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just checked the code. I think extending the existing workaround would be better.
> 
> ```
>   # error: no member named 'file_string' / 'normalize' in 'boost::filesystem::path'
>   env.NIX_CFLAGS_COMPILE = "-UCIFTILIB_BOOST_NO_FSV3 -UCIFTILIB_BOOST_NO_CANONICAL";
> ```

Ah, good idea, thanks.
