From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: add sandbox profile for Darwin
Date: Sun, 07 Sep 2025 03:01:11 +0000
Message-ID: <383377.c3263407535@nixpkgs.nixlore.dev>
In-Reply-To: <383377@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377#issuecomment-3263407535
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Completely missed the ping here.

FWIW, I think allowing SysV IPC in the sandbox is [not a great idea](https://github.com/NixOS/nixpkgs/pull/431202#issuecomment-3193168883), unless it can be restricted further, which would require more research. Is there a way to get Postgres to… not do that?
