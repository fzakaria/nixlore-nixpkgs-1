From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ply: 2.1.1+ -> 2.4.0
Date: Sun, 25 Jan 2026 16:57:32 +0000
Message-ID: <404981.c3796953302@nixpkgs.nixlore.dev>
In-Reply-To: <404981@nixpkgs.nixlore.dev>
References: <404981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404981#issuecomment-3796953302
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Selftests succeed again with the added patch.

```
Verifying kernel config (/proc/config.gz)... OK
Ensuring that debugfs is mounted... OK
Verifying kprobe... OK
Verifying tracepoint... OK
Verifying special... OK
Verifying interval... OK
```

@Mic92 @mbbx6spp can we get this merged?
