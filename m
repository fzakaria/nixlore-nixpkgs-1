From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeradius: add option to compile with postgres
Date: Mon, 30 Sep 2024 13:49:06 +0000
Message-ID: <265762.c2383251728@nixpkgs.nixlore.dev>
In-Reply-To: <265762@nixpkgs.nixlore.dev>
References: <265762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265762#issuecomment-2383251728
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: The option `users.users.radius.groups' does not exist. Definition values:
- In `/nix/store/dydzypqcqa8zyrblh5jmzl1jxgx5skjz-source/nixos/modules/services/networking/freeradius.nix': "radius"
```

Either `group` for the primary group or `extraGroups` for additional ones, but not `groups`.
