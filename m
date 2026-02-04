From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scarab: Missing dependency on bc
Date: Wed, 04 Feb 2026 09:04:28 +0000
Message-ID: <421274.c3846198815@nixpkgs.nixlore.dev>
In-Reply-To: <421274@nixpkgs.nixlore.dev>
References: <421274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421274#issuecomment-3846198815
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bc` _should_ already be available at runtime:

```
runtimeDeps = [
  bc
];
```
