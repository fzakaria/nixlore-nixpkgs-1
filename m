From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: init at 0.10.1
Date: Sun, 03 Mar 2024 17:33:26 +0000
Message-ID: <278126.c1975239370@nixpkgs.nixlore.dev>
In-Reply-To: <278126@nixpkgs.nixlore.dev>
References: <278126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278126#issuecomment-1975239370
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yeah, firewalld is not avahi. Not sure why that didn't click in my head. I wrapped it in a module with Avahi and it appears to start fine?
```
# wivrn-server
WiVRn v0.0.0 starting
Removing stale socket file /run/user/1000/wivrn_comp_ipc
Service published: silver
```
