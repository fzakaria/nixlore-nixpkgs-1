From: "knoopx" <knoopx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama systemd service hardening is too agressive
Date: Wed, 31 Jul 2024 10:12:01 +0000
Message-ID: <331069.c2260160126@nixpkgs.nixlore.dev>
In-Reply-To: <331069@nixpkgs.nixlore.dev>
References: <331069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331069#issuecomment-2260160126
X-GitHub-Login: knoopx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some additional findings, nvidia device group names are definitely driver version dependent, this is what I get on 555 (`nvidia-frontend` is gone):

```
195 nvidia
195 nvidia-modeset
195 nvidiactl
245 nvidia-uvm
246 nvidia-nvswitch
247 nvidia-nvlink
248 nvidia-caps
249 nvidia-caps-imex-channels
```
