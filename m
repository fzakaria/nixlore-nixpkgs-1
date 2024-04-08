From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: exclude patch of removed tests
Date: Mon, 08 Apr 2024 11:22:10 +0000
Message-ID: <302544.c2042493594@nixpkgs.nixlore.dev>
In-Reply-To: <302544@nixpkgs.nixlore.dev>
References: <302544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302544#issuecomment-2042493594
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From briefly looking at this, they backported some commits which touched this other test directory (which we delete in postFetch because otherwise the chromium src exceeds the hydra size limit)?
If this is what happened, I can confirm this is the correct way to fix it.

8 Apr 2024 13:20:00 Jhonas Wernery ***@***.***>:

> 
> @teutat3s[https://github.com/teutat3s] requested your review on: #302544[https://github.com/NixOS/nixpkgs/pull/302544] electron: exclude patch of removed tests.
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/302544#event-12391157647], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AURNSZOAIV67U6P7J6KV2U3Y4J4N5AVCNFSM6AAAAABF4PHBPSVHI2DSMVQWIX3LMV45UABCJFZXG5LFIV3GK3TUJZXXI2LGNFRWC5DJN5XDWMJSGM4TCMJVG43DINY].
> You are receiving this because your review was requested.
> [Tracking image][https://github.com/notifications/beacon/AURNSZKHXHG22DEWO7ZC6FLY4J4N5A5CNFSM6AAAAABF4PHBPSWGG33NNVSW45C7OR4XAZNWJFZXG5LFIV3GK3TUJZXXI2LGNFRWC5DJN5XKUY3PNVWWK3TUL5UWJTYAAAAAFYUSB6HQ.gif]
>
