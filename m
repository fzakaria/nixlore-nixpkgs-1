From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Nautilus not recognizing hardware keys for SFTP.
Date: Wed, 17 Apr 2024 13:49:52 +0000
Message-ID: <304647.c2061311105@nixpkgs.nixlore.dev>
In-Reply-To: <304647@nixpkgs.nixlore.dev>
References: <304647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304647#issuecomment-2061311105
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have you logged out and logged in after setting it? If so have you tried `ssh-add -K`?

I rebooted. Now tried again with ssh-add -K and got this:
```
$ ssh-add -K                                                                                                                                                                                  │$ ssh home
Enter PIN for authenticator:                                                                                                                                                                  │root@192.168.1.2: Permission denied (publickey).
Provider "internal" returned failure -1                                                                                                                                                       │
Unable to load resident keys: invalid format
```
