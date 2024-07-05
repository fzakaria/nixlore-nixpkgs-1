From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Containers/toolbox seems broken
Date: Fri, 05 Jul 2024 12:37:18 +0000
Message-ID: <324804.c2210803803@nixpkgs.nixlore.dev>
In-Reply-To: <324804@nixpkgs.nixlore.dev>
References: <324804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324804#issuecomment-2210803803
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `podman rmi` shows these warnings : 
```
WARN[0000] Found incomplete layer "21246c9766d5524c1cf78e884443e7740b3c6a0b1eda1489972388985f894138", deleting it
WARN[0000] Unexpected error on reading Additional Layer Store pointer open /home/kenshin/.local/share/containers/storage/overlay/21246c9766d5524c1cf78e884443e7740b3c6a0b1eda1489972388985f894138/additionallayer: permission denied
```

But no deletion was done.
