From: "carldots" <carldots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to start due to segmentation fault
Date: Sat, 24 Aug 2024 11:01:10 +0000
Message-ID: <324875.c2308355036@nixpkgs.nixlore.dev>
In-Reply-To: <324875@nixpkgs.nixlore.dev>
References: <324875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324875#issuecomment-2308355036
X-GitHub-Login: carldots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same error and found a solution that worked for me. Restarting the PipeWire systemd service resolved the issue, although this is a temporary fix since the problem recurs after a reboot. You can restart the service by running the following command as a normal user:

```
systemctl --user restart pipewire
```
