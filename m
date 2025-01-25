From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sat, 25 Jan 2025 18:20:56 +0000
Message-ID: <374944.c2614055036@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2614055036
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since upstream's API provides a source hash, it might be nicer to update based on those:
> 
> Here's what we get from the download source:
> 
> ```shell
> $ curl -s https://download.todesktop.com/230313mzl4w4u92/latest-linux.yml                                                                                          
> version: 0.45.2
> files:
>   - url: cursor-0.45.2-build-250123mhituoa6o-x86_64.AppImage
>     sha512: kyDkblK5SNjdQ8Oz1ZU9KamqAbXTLlYnt3icxcCnY2++6nfBNqHDDQQvbONIgtWOgnrmsN3kk+NPbjjkWpZp+w==
>     size: 154323830
>     blockMapSize: 162698
>   - url: cursor-0.45.2-build-250123mhituoa6o-amd64.deb
>     sha512: LFpJIhOiSzSkSO/kiQEFtg0tEqfibXlN56e8xy8qxJU3nOR/Ok3ztOlvfvs/HJtwo3Kii2Ys9ZwsHFIzCEbsbw==
>     size: 103114782
>   - url: cursor-0.45.2-build-250123mhituoa6o-x86_64.rpm
>     sha512: 2wqoiJ841epbnnWsZvcHEpXPGPibAngYY92o5iMbmGrsP00fXSVDKkM/SskCZRBe8GpzmzbGCA9jYM3ugEkmOQ==
>     size: 103986380
> path: cursor-0.45.2-build-250123mhituoa6o-x86_64.AppImage
> sha512: kyDkblK5SNjdQ8Oz1ZU9KamqAbXTLlYnt3icxcCnY2++6nfBNqHDDQQvbONIgtWOgnrmsN3kk+NPbjjkWpZp+w==
> releaseDate: '2025-01-23T03:28:01.712Z'
> ```
> 
> Those hashes look promising.

Yeah, I had checked exactly that, and plain `sha512` file hashes are pretty-much perfect.
