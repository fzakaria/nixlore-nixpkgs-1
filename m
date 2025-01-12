From: "cccslater" <cccslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Soteria systemd service does not start
Date: Sun, 12 Jan 2025 21:43:15 +0000
Message-ID: <373290.c2585927501@nixpkgs.nixlore.dev>
In-Reply-To: <373290@nixpkgs.nixlore.dev>
References: <373290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373290#issuecomment-2585927501
X-GitHub-Login: cccslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specific error:
```
Error: environment variable not found
 Location:
     src/main.rs:88:20
```
Which corresponds to `Value::new(std::env::var("XDG_SESSION_ID")?)`. I suppose sway doesn't set this variable

Also, even if I run soteria manually, nautilus can't connect: `gvfsd-admin: line 1: pkexec: command not found`, but this is a separate issue, I think.
