From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: arandr
Date: Fri, 28 Mar 2025 15:35:12 +0000
Message-ID: <383869.c2761711390@nixpkgs.nixlore.dev>
In-Reply-To: <383869@nixpkgs.nixlore.dev>
References: <383869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383869#issuecomment-2761711390
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @raboof and @gepbird , I will go ahead with it. From my initial findings, the manpage issue is caused timestamp as well as every other manpage issue making packages non deterministic. While I said so is because I noticed same pattern with kitty manpage issue. 

I also believe that fixing the manpage issue will fix the record issue which is caused by different hash and this is caused by manpage issue. So I believe by fixing the manpage, it will fix the record hashing issue.
