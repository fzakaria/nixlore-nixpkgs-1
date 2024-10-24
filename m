From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamcmd/steam-run - bwrap: Can't chdir to ...: No such file or directory
Date: Thu, 24 Oct 2024 18:10:28 +0000
Message-ID: <350983.c2436042395@nixpkgs.nixlore.dev>
In-Reply-To: <350983@nixpkgs.nixlore.dev>
References: <350983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350983#issuecomment-2436042395
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all I have:
```
Oct 24 19:51:51 diniamo-SERVER systemd[1]: Starting Satisfactory dedicated server...
Oct 24 19:51:51 diniamo-SERVER satisfactory-pre-start[1611]: bwrap: Can't chdir to /var/lib/satisfactory: No such file or directory
Oct 24 19:51:51 diniamo-SERVER systemd[1]: satisfactory.service: Control process exited, code=exited, status=1/FAILURE
Oct 24 19:51:51 diniamo-SERVER systemd[1]: satisfactory.service: Failed with result 'exit-code'.
Oct 24 19:51:51 diniamo-SERVER systemd[1]: Failed to start Satisfactory dedicated server.```
