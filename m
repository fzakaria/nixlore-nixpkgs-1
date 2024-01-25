From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dxvk broken: missing libmcfgthread-1.dll, stack overflow while initializing
Date: Thu, 25 Jan 2024 03:49:55 +0000
Message-ID: <283642.c1909298964@nixpkgs.nixlore.dev>
In-Reply-To: <283642@nixpkgs.nixlore.dev>
References: <283642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283642#issuecomment-1909298964
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think dxvk just doesn't work with gcc 13 mcfgthreads...

```
04d4:err:module:loader_init "d3d9.dll" failed to initialize, aborting
04d4:err:module:loader_init Initializing dlls for L"app.exe" failed, status c00000fd
```
