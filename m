From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.5.7 -> 0.6.0
Date: Mon, 23 Dec 2024 13:32:00 +0000
Message-ID: <363956.c2559718147@nixpkgs.nixlore.dev>
In-Reply-To: <363956@nixpkgs.nixlore.dev>
References: <363956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363956#issuecomment-2559718147
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `dx new` seems to just fail now

Seems to works fine for me on aarch64-linux.
@cafkafk what command are you running exactly?

```
[cmullan@home] ~/workspace/nixpkgs master
> nix run .#dioxus-cli -- --version                                                                                                                13:28:36
dioxus 0.6.0 (was built without git repository)
[cmullan@home] ~/workspace/nixpkgs master
> nix run .#dioxus-cli -- new project                                                                                                              13:28:41
✔ 🤷   Which sub-template should be expanded? · Workspace
✔ 🤷   Do you want to use Dioxus Fullstack? · true
✔ 🤷   Do you want to use Dioxus Router? · true
[cmullan@home] ~/workspace/nixpkgs master
> tree project/                                                                                                                          (took 4s) 13:28:50
project/
├── Cargo.toml
├── README.md
├── desktop
│   ├── Cargo.toml
│   ├── assets
│   │   ├── blog.css
│   │   └── main.css
│   └── src
│       ├── main.rs
│       └── views
│           ├── blog.rs
│           ├── home.rs
│           └── mod.rs
├── mobile
│   ├── Cargo.toml
│   ├── assets
│   │   ├── blog.css
│   │   └── main.css
│   └── src
│       ├── main.rs
│       └── views
│           ├── blog.rs
│           ├── home.rs
│           └── mod.rs
├── server
│   ├── Cargo.toml
│   └── src
│       └── lib.rs
├── ui
│   ├── Cargo.toml
│   ├── assets
│   │   ├── header.svg
│   │   └── styling
│   │       ├── echo.css
│   │       ├── hero.css
│   │       └── navbar.css
│   └── src
│       ├── echo.rs
│       ├── hero.rs
│       ├── lib.rs
│       └── navbar.rs
└── web
    ├── Cargo.toml
    ├── assets
    │   ├── blog.css
    │   ├── favicon.ico
    │   └── main.css
    └── src
        ├── main.rs
        └── views
            ├── blog.rs
            ├── home.rs
            └── mod.rs

18 directories, 35 files
```
