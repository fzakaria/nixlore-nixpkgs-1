From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: John - ssh2john: AttributeError: module 'base64' has no attribute 'decodestring'
Date: Fri, 17 Nov 2023 11:05:22 +0000
Message-ID: <267978.c1816169781@nixpkgs.nixlore.dev>
In-Reply-To: <267978@nixpkgs.nixlore.dev>
References: <267978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267978#issuecomment-1816169781
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue 2 years long!

Can we bundle older python with john or apply workaround stated in mentioned issue?

`$ sed 's/decodestring/decodebytes/' /usr/bin/ssh2john | python3.9 - id_rsa`

On November 17, 2023 1:08:36 AM UTC, h7x4 ***@***.***> wrote:
>This seems like an upstream issue. [`base64.decodestring` has been deprecated since python 3.1 and was removed completely in python 3.9](https://github.com/python/cpython/issues/83532)
>
>See https://github.com/openwall/john/issues/4564
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/267978#issuecomment-1815576034
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
