From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: styluslabs-write: fails to launch on x86_64-linux
Date: Tue, 11 Nov 2025 03:10:21 +0000
Message-ID: <416488.c3514814546@nixpkgs.nixlore.dev>
In-Reply-To: <416488@nixpkgs.nixlore.dev>
References: <416488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416488#issuecomment-3514814546
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu thanks for looking into this.
For what it's worth, the error I get on my real system is slightly different and doesn't include the error messages that explicitly mention a driver:
```
$ Write 
Write rb13572e
Fontconfig warning: using without calling FcInit()
nvg2: 8 x 2 threads
Segmentation fault         (core dumped) Write
```
