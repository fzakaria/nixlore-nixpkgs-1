From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedriver: doesn't work on KDE plasma - TLS/SSL support not available; install glib-networking
Date: Fri, 10 May 2024 12:02:04 +0000
Message-ID: <308666.c2104487574@nixpkgs.nixlore.dev>
In-Reply-To: <308666@nixpkgs.nixlore.dev>
References: <308666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308666#issuecomment-2104487574
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@massix never mind, I'm dumb, forgot to change the package used in `ExecStart`, now the error doesn't appear, but the window comes up grey?

![image](https://github.com/NixOS/nixpkgs/assets/41551785/6ccb93d8-c16a-4265-a707-0d6ff947d1b5)
