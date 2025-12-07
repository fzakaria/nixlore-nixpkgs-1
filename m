From: "Sahityaaryan" <Sahityaaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: surf: fail to launch [nixos/nix-shell]
Date: Sun, 07 Dec 2025 07:14:25 +0000
Message-ID: <385315.c3621767349@nixpkgs.nixlore.dev>
In-Reply-To: <385315@nixpkgs.nixlore.dev>
References: <385315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385315#issuecomment-3621767349
X-GitHub-Login: Sahityaaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Actually as surf is an older application which is built for X11 display protocol and can't say about you but I am having wayland by gnome so when it's calling the "X_ChangeProperty" function which is an X11 function and that is triggering the BadWindow error


For solution you can use the "GDK_BACKEND=x11" which forces your GDK to use x11 protocol

```bash
GDK_BACKEND=x11 surf https://google.com
```

I am having Nixos: 25.05
