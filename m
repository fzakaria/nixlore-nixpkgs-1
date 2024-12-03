From: "charging1948" <charging1948@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard not working when prompted for LUKS password
Date: Tue, 03 Dec 2024 11:18:02 +0000
Message-ID: <297538.c2514263639@nixpkgs.nixlore.dev>
In-Reply-To: <297538@nixpkgs.nixlore.dev>
References: <297538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297538#issuecomment-2514263639
X-GitHub-Login: charging1948
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also encounter the same problem, but i have connected the keyboard through a usb-c dock.

Output of dmesg:
```
[   14.375532] xhci_hcd 0000:08:00.3: xHCI host not responding to stop endpoint command
[   14.389014] xhci_hcd 0000:08:00.3: xHCI host controller not responding, assume dead
[   14.389058] xhci_hcd 0000:08:00.3: HC died; cleaning up
```

When i plugin the keyboard into my laptop directly, i dont encounter any issues.

Do you also use a dock for connection the keyboard to your pc?
