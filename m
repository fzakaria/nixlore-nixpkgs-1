From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup: periodic timers that for machines that are often suspended?
Date: Mon, 29 Apr 2024 19:01:25 +0000
Message-ID: <303322.c2083455503@nixpkgs.nixlore.dev>
In-Reply-To: <303322@nixpkgs.nixlore.dev>
References: <303322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303322#issuecomment-2083455503
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Until then trying this out with:

```
systemd.timers."borgbackup-job-home-aengelen".timerConfig.Persistent = lib.mkForce true
```
