From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.3.0
Date: Tue, 06 May 2025 12:55:09 +0000
Message-ID: <404423.c2854472010@nixpkgs.nixlore.dev>
In-Reply-To: <404423@nixpkgs.nixlore.dev>
References: <404423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404423#issuecomment-2854472010
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> ` [2025-05-06T10:22:46.014] [ERROR] server - Error: ENOENT: no such file or directory, open '/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/var/dirty.db'`
> 
> looks like you haven't set a absolute database path in the settings.json in line 209.
> 
> A future nix module with appropriate settings options would make this easier.

That worked, thanks :)

(I was editing an outdated settings.json, oops).

And yes, a nixos module that sets these by default, allows configuring etherpad with nix and starts a systemd service would be nice in the future.
