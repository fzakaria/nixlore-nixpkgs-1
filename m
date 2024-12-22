From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Sun, 22 Dec 2024 15:27:05 +0000
Message-ID: <309642.c2558492669@nixpkgs.nixlore.dev>
In-Reply-To: <309642@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#issuecomment-2558492669
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've got this working!
>
> https://gist.github.com/PerchunPak/ffc206405e219209f1cddde26373de09
>
> Though firefox and chrome don't detect system proxy, but I can reach it with
>
> ```
> ~ ❯ curl -x "http://localhost:9080" example.com
> <html>
> <head>
> <title>This is an HTTP CONNECT tunnel, not a full HTTP Proxy</title>
> </head>
> <body>
> <h1>This is an HTTP CONNECT tunnel, not an HTTP proxy.</h1>
> <p>
> It appears you have configured your web browser to use this Tor port as
> an HTTP proxy.
> </p><p>
> This is not correct: This port is configured as a CONNECT tunnel, not
> an HTTP proxy. Please configure your client accordingly.  You can also
> use HTTPS; then the client should automatically use HTTP CONNECT.</p>
> <p>
> See <a href="https://www.torproject.org/documentation.html">https://www.torproject.org/documentation.html</a> for more information.
> </p>
> </body>
> </html>
> ```
Thanks for getting it running 👍
I'll apply your patch.
