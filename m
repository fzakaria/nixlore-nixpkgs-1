From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Tue, 01 Oct 2024 13:21:44 +0000
Message-ID: <344875.c2385822758@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2385822758
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added the missing `atk` lib, it's a bit different now:
> 
> ```
> ❯ ./result/bin/workspacesclient
> 
> (workspacesclient:2420294): GLib-GIO-ERROR **: 22:58:48.023: No GSettings schemas are installed on the system
> fish: Job 1, './result/bin/workspacesclient' terminated by signal SIGTRAP (Trace or breakpoint trap)
> ❯
> ```

Try adding dbus.
