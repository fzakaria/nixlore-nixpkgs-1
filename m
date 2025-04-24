From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin4-desktopmode: runs in flask app despite SERVER_MODE=False
Date: Thu, 24 Apr 2025 04:37:26 +0000
Message-ID: <401204.c2826361481@nixpkgs.nixlore.dev>
In-Reply-To: <401204@nixpkgs.nixlore.dev>
References: <401204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401204#issuecomment-2826361481
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are absolutely right. This would require to package `electron` as well. Currently, the `desktop-mode` only applies the config for a personal installation for single-user, but still runs in the normal webbrowser. I never thought of this as a problem and the work to make electron work seems like quite a hassle.
Do you have a specific work case which requires `pgadmin` to not run in the browser? I'm open about suggestions and/or PRs to implement an electron-based desktop mode 👍
