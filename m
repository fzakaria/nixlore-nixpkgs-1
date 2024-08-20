From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbox-services: init at 0.6.0
Date: Tue, 20 Aug 2024 08:17:26 +0000
Message-ID: <335821.c2298254173@nixpkgs.nixlore.dev>
In-Reply-To: <335821@nixpkgs.nixlore.dev>
References: <335821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335821#issuecomment-2298254173
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which build command is executed?

```
cargo build -j 32 --target x86_64-unknown-linux-gnu --offline --profile release
```

is used .
