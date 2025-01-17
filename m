From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: Build remote server
Date: Fri, 17 Jan 2025 11:38:47 +0000
Message-ID: <366966.c2598175149@nixpkgs.nixlore.dev>
In-Reply-To: <366966@nixpkgs.nixlore.dev>
References: <366966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366966#issuecomment-2598175149
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary provided and uploaded by upstream Zed appears to be a static binary now and runs without issues on my remote NixOS host, so in my opinion this issue is resolved:

```console
➜  ~ ls .zed_server
zed-remote-server-stable-0.169.2
➜  ~ file .zed_server/zed-remote-server-stable-0.169.2
.zed_server/zed-remote-server-stable-0.169.2: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), static-pie linked, BuildID[sha1]=b1ac2c83127e7a9a072840cd7c24d7d125c1b655, not stripped
➜  ~ ldd .zed_server/zed-remote-server-stable-0.169.2
	statically linked
```

Edit: ah the issue never was about not being able to connect to NixOS, just about wanting to use a reproducibly built binary instead of the upstream one...
