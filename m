From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sql-formatter: 15.4.2 -> 15.4.3, migrate from nodePackages
Date: Thu, 17 Oct 2024 02:07:10 +0000
Message-ID: <323304.c2418342645@nixpkgs.nixlore.dev>
In-Reply-To: <323304@nixpkgs.nixlore.dev>
References: <323304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323304#issuecomment-2418342645
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how long does this take to build on your system? linux ofborg times out after 1 hour, and darwin fails with ` > error Error: EACCES: permission denied, open '/tmp/home/.yarnrc'`

There was an error with `npmInstallHook`, I've confirmed this now works with `yarnInstallHook`.
