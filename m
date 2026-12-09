From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] telegram-desktop: 7.4.4 -> 7.5.3
Date: Wed, 09 Dec 2026 23:17:33 +0000
Message-ID: <595331.c7569086245@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7569086245
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209231733.eHoyK-qMIXoylpezZnA7ER-HkBNsrgYpviyEi8-65eY@z>

> Likely, but for packaged application is the hash verification still useful? It is disabled on linux, so I've added a patch also disabling that on darwin: [43dc236](https://github.com/NixOS/nixpkgs/pull/595331/commits/43dc236683000957d9e0834915aaefe4ed2adc98)

I have a feel disabling the pin upstream will be troublesome. So I will be very thankful if you test the patch so that it could be upstreamed that way at least (if you need an upstream fix).
