From: "xabufr" <xabufr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Wed, 09 Apr 2025 21:50:40 +0000
Message-ID: <345652.c2791069326@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-2791069326
X-GitHub-Login: xabufr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nazarewk I've got the exact same coredump, launching mongod manually gave me the following error:

```
'/nix/store/jnm9ps03z6s50q0kr5r3…' terminated by signal SIGILL (Instruction illégale)
```

I run it on a "weak" Intel Atom C3558R.
Changing mongo to `mongodb-7_0` fixes the issue.
