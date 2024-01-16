From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Tue, 16 Jan 2024 12:28:31 +0000
Message-ID: <280279.c1893646456@nixpkgs.nixlore.dev>
In-Reply-To: <280279@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#issuecomment-1893646456
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, now that I think about this. I guess it worked just fine because of the log line 

```
Installing: /nix/store/iyysy6nv6w55cy2lkignza88hdascpa9-gdal-3.8.2/lib/jni/libgdalalljni.dylib
```

but the test fails. I don't have experience with Mac.
