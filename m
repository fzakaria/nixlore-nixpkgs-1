From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio3_{9,8}: fix build
Date: Sun, 28 Jan 2024 12:16:11 +0000
Message-ID: <284481.c1913576717@nixpkgs.nixlore.dev>
In-Reply-To: <284481@nixpkgs.nixlore.dev>
References: <284481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284481#issuecomment-1913576717
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and thanks for observing the issue and fixing it! Changes look pretty good to me, though I noticed there's a `pkgs/by-name` CI error I don't fully understand, and I would like the commit messages to be:

```
gnuradio3_9Minimal: fix compilation with gcc 13
gnuradio3_8Minimal: fix build by using gcc 12
```
