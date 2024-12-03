From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `--enable-wayland-ime` with `--enable-wayland-ime=true` for the arguments to properly work
Date: Tue, 03 Dec 2024 14:54:44 +0000
Message-ID: <361341.c2514797180@nixpkgs.nixlore.dev>
In-Reply-To: <361341@nixpkgs.nixlore.dev>
References: <361341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361341#issuecomment-2514797180
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related #357956 , upstream issue for VSCode: [microsoft/vscode#234479](https://github.com/microsoft/vscode/issues/234479)
> 
> @stereomato Could you try with `code --disable-font-subpixel-positioning=true hello.txt`
> 
> EDIT: works for me

yup! works here!
