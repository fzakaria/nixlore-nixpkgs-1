From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Devicemapper is deprecated from docker ver. 25
Date: Mon, 05 Aug 2024 14:30:02 +0000
Message-ID: <332478.c2269219520@nixpkgs.nixlore.dev>
In-Reply-To: <332478@nixpkgs.nixlore.dev>
References: <332478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332478#issuecomment-2269219520
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. A better commit message would be:
 
```
nixos/docker: remove devicemapper from the list of options.virtualisation.docker.storageDriver
```

2. It needs a deprecation notice. Unfortunately I do not remember how to write one :(
