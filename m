From: "kernelwernel" <kernelwernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Tue, 08 Jul 2025 17:25:42 +0000
Message-ID: <390431.c3049743718@nixpkgs.nixlore.dev>
In-Reply-To: <390431@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#issuecomment-3049743718
X-GitHub-Login: kernelwernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works for me. I am happy to build on my x86 machine and provide error messages since waiting for queued CI builds on that platform can take quite a while.

I've had a few MacOS guys use the release and I've never encountered the error you got, not sure why. It also doesn't help that having CI/CDs for MacOS is a massive hassle.

But anyways, I'm 99% the issue is fixed [here](https://github.com/kernelwernel/VMAware/tree/f1d0e38db68319b238140d1b7657b1ed804812fb).

I was also thinking of releasing a 2.4.2 which is pretty much ready at this point. Would you prefer having the upstream 2.4.1 or wait for the 2.4.2? If it's the latter, I can release it within 24 hours. While I would usually treat this as a new release candidate in my personal release process by waiting for around a week, the fix was pretty simple and I'm sure beyond a reasonable doubt that it should work as intended.
