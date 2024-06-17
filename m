From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ejabberd: 23.10 -> 24.07
Date: Mon, 17 Jun 2024 22:11:07 +0000
Message-ID: <320617.c2174520241@nixpkgs.nixlore.dev>
In-Reply-To: <320617@nixpkgs.nixlore.dev>
References: <320617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320617#issuecomment-2174520241
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a way to handle the optional deps, my `ejabberd` instance uses SQLite and I got:

```
ejabberdctl[526]: 2024-06-17 22:05:03.285680+00:00 [critical] Failed to start Erlang application 'sqlite3': no such file or directory: sqlite3.app. This usually means that ejabberd or Erlang was compiled/installed incorrectly.
```
