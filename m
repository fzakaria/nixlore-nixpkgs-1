From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: logs confusing errors in chrooted environment
Date: Fri, 02 Aug 2024 18:41:27 +0000
Message-ID: <331729.c2265944949@nixpkgs.nixlore.dev>
In-Reply-To: <331729@nixpkgs.nixlore.dev>
References: <331729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331729#issuecomment-2265944949
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what to do here. We can't redirect the output of `systemd-run` itself since we need its output. Maybe we could test a simple program inside `systemd-run` before running the activation (and this can have its output redirected), but I really don't like this option.

All in all, I hate `nixos-rebuild` script and how complex it is to change and ensure its correctness. I would love to have it rewritten in another programming language, but I think this will probably never happen considering the complexity of such task.

CC @roberth.
