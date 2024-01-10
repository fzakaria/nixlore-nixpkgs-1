From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oculante: fails to start (missing opengl)
Date: Wed, 10 Jan 2024 02:17:39 +0000
Message-ID: <276729.c1884083365@nixpkgs.nixlore.dev>
In-Reply-To: <276729@nixpkgs.nixlore.dev>
References: <276729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276729#issuecomment-1884083365
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. Using nVidia GPU.

```
$ glxinfo
name of display: :0
display: :0  screen: 0
direct rendering: Yes
server glx vendor string: NVIDIA Corporation
server glx version string: 1.4
...
```
