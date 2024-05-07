From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Tue, 07 May 2024 19:51:09 +0000
Message-ID: <309911.c2099183739@nixpkgs.nixlore.dev>
In-Reply-To: <309911@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#issuecomment-2099183739
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I'm confused. `systemd-journald.socket` remains  and will persist across `soft-reboot`

so where is the

```
May 07 21:11:02 utm (activate)[6377]: systemd-soft-reboot.service: Failed to connect stdout to the journal socket, ignoring: Connection refused
```
coming from?
