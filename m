From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qq: 3.2.17-2025.5.21 -> 3.2.18-2025.6.16 and init darwin at 6.9.75-2025.6.16
Date: Sat, 21 Jun 2025 13:04:43 +0000
Message-ID: <417506.r2947762094@nixpkgs.nixlore.dev>
In-Reply-To: <417506@nixpkgs.nixlore.dev>
References: <417506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417506#pullrequestreview-2947762094
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

QQ would update itself and some strange problems would happen 👎🏻 
```
(node:42116) UnhandledPromiseRejectionWarning: Error: node-loader:
Error: libX11-xcb.so.1: cannot open shared object file: No such file or directory
    at 16350 (/home/vespr/.config/QQ/versions/3.2.17-35184/application.asar/678.background.js:1:1614728)
    at a (/home/vespr/.config/QQ/versions/3.2.17-35184/application.asar/background.js:1:7995)
    at 10514 (/home/vespr/.config/QQ/versions/3.2.17-35184/application.asar/678.background.js:1:679715)
    at a (/home/vespr/.config/QQ/versions/3.2.17-35184/application.asar/background.js:1:7995)
    at o (/home/vespr/.config/QQ/versions/3.2.17-35184/application.asar/678.background.js:1:678803)
    at get session (/home/vespr/.config/QQ/versions/3.2.17-35184/application.asar/678.background.js:1:678884)
    at get ntSession (/home/vespr/.config/QQ/versions/3.2.17-35184/application.asar/678.background.js:1:678924)
    at 51989 (/home/vespr/.config/QQ/versions/3.2.17-35184/application.asar/678.background.js:1:679597)
    at a (/home/vespr/.config/QQ/versions/3.2.17-35184/application.asar/background.js:1:7995)
    at 55190 (/home/vespr/.config/QQ/versions/3.2.17-35184/application.asar/678.background.js:1:645025)
(Use `qq --trace-warnings ...` to show where the warning was created)
```

Reviewed-by: Nyxvectar <Nyxvectar@users.noreply.github.com>
