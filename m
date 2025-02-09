From: "micartey" <micartey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenTabletDriver user service is missing
Date: Sun, 09 Feb 2025 00:34:16 +0000
Message-ID: <318274.c2646000298@nixpkgs.nixlore.dev>
In-Reply-To: <318274@nixpkgs.nixlore.dev>
References: <318274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318274#issuecomment-2646000298
X-GitHub-Login: micartey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, but my `graphical-session.target` service is running:

```
daniel@home ~ systemctl --user status graphical-session.target
● graphical-session.target - Current graphical user session
     Loaded: loaded (/etc/systemd/user/graphical-session.target; static)
     Active: active since Sun 2025-02-09 00:07:08 CET; 1h 26min ago
 Invocation: ff0903169d274878b7a4ab55ea11c9de
       Docs: man:systemd.special(7)

Feb 09 00:07:08 home systemd[2707]: Reached target Current graphical user session
```
