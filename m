From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitorcontrol: 4.2.0 -> 4.3.3
Date: Wed, 15 Jan 2025 19:30:16 +0000
Message-ID: <373444.c2593771340@nixpkgs.nixlore.dev>
In-Reply-To: <373444@nixpkgs.nixlore.dev>
References: <373444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373444#issuecomment-2593771340
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @kashw2 thanks for your PR! Unfortunately I can't seem to reproduce your build. This is the end of my build logs:

```
$ nix build .#monitorcontrol
...

       > ERROR: Dangerous link path was ignored : MonitorControl/Applications : /Applications
       >
       > Sub items Errors: 1
       >
       > Archives with Errors: 1
       >
       > Sub items Errors: 1
       > do not know how to unpack source archive /nix/store/qs9lcds18lyj35nssdhj5sj2x48310b9-MonitorControl.4.3.2.dmg
```
I do not have much experience unpacking `.dmg`s but I will look into this and with a bit of luck hopefully fix it soon
