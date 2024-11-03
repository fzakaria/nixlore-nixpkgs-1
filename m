From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running Squeekboard under SwayWM
Date: Sun, 03 Nov 2024 17:41:41 +0000
Message-ID: <353415.c2453507845@nixpkgs.nixlore.dev>
In-Reply-To: <353415@nixpkgs.nixlore.dev>
References: <353415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353415#issuecomment-2453507845
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's normal, you have to 
```
busctl call --user sm.puri.OSK0 /sm/puri/OSK0 sm.puri.OSK0 SetVisible b true

busctl call --user sm.puri.OSK0 /sm/puri/OSK0 sm.puri.OSK0 SetVisible b false
```

To unhide and hide the it

See https://gitlab.gnome.org/World/Phosh/squeekboard#running for other methods
