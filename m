From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Tue, 14 Jan 2025 18:43:37 +0000
Message-ID: <373790.c2590847522@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2590847522
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also to generate man pages your need to install [`scdoc`](https://git.sr.ht/~sircmpwn/scdoc) before build.

Adding `scdoc` to `nativeBuildInputs` does cause meson to attempt to generate the man pages, but it fails :(
It's complaining that there is no `jinja2` module... despite the fact that it's able to successfully use `jinja2` when building the main app.
![image](https://github.com/user-attachments/assets/c3b5e536-3dbf-490c-ab45-25dc9c26c5a4)

----

> The execute flag is set here using `install_mode` kwargs:

I'm a bit confused about how this would apply itself... are you saying there's a flag I need to give meson during install? Forgive me, I'm not very familiar with this build system.
