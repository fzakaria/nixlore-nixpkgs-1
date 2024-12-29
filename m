From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_31: fix build after llvm bump
Date: Sun, 29 Dec 2024 15:30:59 +0000
Message-ID: <368966.c2564759692@nixpkgs.nixlore.dev>
In-Reply-To: <368966@nixpkgs.nixlore.dev>
References: <368966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368966#issuecomment-2564759692
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 looked into this when I was asleep and noticed another build error at the very end

```
[50281/50420] CXX obj/electron/electron_lib/keyboard_util.o
```

and fixed that as well :)

Thanks!
