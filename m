From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] museum: 1.0.4 -> 1.0.10
Date: Sat, 24 May 2025 00:02:34 +0000
Message-ID: <407753.c2906059610@nixpkgs.nixlore.dev>
In-Reply-To: <407753@nixpkgs.nixlore.dev>
References: <407753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407753#issuecomment-2906059610
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely broke my installation:

```
May 24 01:44:43 yuyu museum[7425]: panic: html/template: pattern matches no files: `web-templates/*`
May 24 01:44:43 yuyu museum[7425]: goroutine 1 [running]:
May 24 01:44:43 yuyu museum[7425]: html/template.Must(...)
May 24 01:44:43 yuyu museum[7425]:         html/template/template.go:368
May 24 01:44:43 yuyu museum[7425]: github.com/gin-gonic/gin.(*Engine).LoadHTMLGlob(0xc0005ada00, {0x14ef2f8, 0xf})
May 24 01:44:43 yuyu museum[7425]:         github.com/gin-gonic/gin@v1.9.1/gin.go:255 +0x2f2
May 24 01:44:43 yuyu museum[7425]: main.main()
May 24 01:44:43 yuyu museum[7425]:         github.com/ente-io/museum/cmd/museum/main.go:386 +0x24df
May 24 01:44:43 yuyu systemd[1]: ente.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
May 24 01:44:43 yuyu systemd[1]: ente.service: Failed with result 'exit-code'.
May 24 01:44:43 yuyu systemd[1]: ente.service: Consumed 92ms CPU time, 31.8M memory peak, 5.8M read from disk.

```
