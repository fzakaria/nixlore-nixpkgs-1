From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc-reveng: init at 3.0.6
Date: Sun, 22 Feb 2026 07:54:57 +0000
Message-ID: <375220.c3940440569@nixpkgs.nixlore.dev>
In-Reply-To: <375220@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-3940440569
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has started failing to build for me due to a source hash mismatch.
```
error: hash mismatch in fixed-output derivation '/nix/store/g4hj1brwzr1axd33gm5w0i5rl8b1bg5k-source.drv':
         specified: sha256-+MysvtpynJ8cPzAL75TlrSvUfn34BsLBjLnZt9nXIbE=
            got:    sha256-j/+snFczF0GP492ABvyn/ZIc1JNerD9KJqnfnGA1lak=
```
I am moving this PR back into a draft state, as it should not be merged currently.
