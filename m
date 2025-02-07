From: "imvaskel" <imvaskel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/soteria: does not work as polkit auth agent
Date: Fri, 07 Feb 2025 19:54:09 +0000
Message-ID: <379104.c2643969406@nixpkgs.nixlore.dev>
In-Reply-To: <379104@nixpkgs.nixlore.dev>
References: <379104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379104#issuecomment-2643969406
X-GitHub-Login: imvaskel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OR condition as in the session vs the process id? Unfortunately I did a lot of debugging to get Unix-process working and was unable to, and from what I can gather from introspecting dbus calls, this is actually the standard for polkit agents.
