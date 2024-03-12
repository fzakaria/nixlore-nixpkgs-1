From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] systemd v255
Date: Tue, 12 Mar 2024 13:11:50 +0000
Message-ID: <268521.c1991621126@nixpkgs.nixlore.dev>
In-Reply-To: <268521@nixpkgs.nixlore.dev>
References: <268521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268521#issuecomment-1991621126
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have 255 already. Can this be closed?

Soft-reboot doesn't seem to work though:

```
[arian@utm:~]$ sudo systemctl soft-reboot
[sudo] password for arian: 

Broadcast message from root@utm on pts/1 (Tue 2024-03-12 14:11:23 CET):

The system will soft-reboot now!

Call to Reboot failed: Access denied


```

```
Mar 12 14:12:25 utm sudo[788]: pam_unix(sudo:session): session opened for user root(uid=0) by arian(uid=1000)
Mar 12 14:12:25 utm systemd-logind[655]: The system will soft-reboot now! Mar 12 14:12:25 utm systemd-logind[655]: Unit soft-reboot.target is not-found, refusing operation.
Mar 12 14:12:25 utm sudo[788]: pam_unix(sudo:session): session closed for user root ~
```
