From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_zulip:_5.10.3_=E2=86=92_5.10.4?=
Date: Tue, 09 Jan 2024 09:13:17 +0000
Message-ID: <279756.r1810709297@nixpkgs.nixlore.dev>
In-Reply-To: <279756@nixpkgs.nixlore.dev>
References: <279756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279756#pullrequestreview-1810709297
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got
```
error: unable to execute '/nix/store/6v6gwf5kg4xpi1arxb6wx82c60dv8hln-zulip-5.10.4/bin/zulip-5.10.4': No such file or directory
```
when doing `nix run` (opening shell and execute zulip shows it's working).

Do you want to take the opportunity to add meta.mainProgram?
