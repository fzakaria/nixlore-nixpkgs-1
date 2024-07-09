From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdemu Fails to Run Due to ImportError
Date: Tue, 09 Jul 2024 13:02:44 +0000
Message-ID: <325191.c2217686401@nixpkgs.nixlore.dev>
In-Reply-To: <325191@nixpkgs.nixlore.dev>
References: <325191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325191#issuecomment-2217686401
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>  - host os: `Linux 6.6.30-rt30, NixOS, 24.05 (Uakari), 24.05.20240507.b211b39`
> ```

I can't reproduce this issue on `release-24.05` or `unstable`. It looks like you may be running an outdated version. Can you verify that your problem persists with the fixes from https://github.com/NixOS/nixpkgs/issues/311690, @JoNilsson?
