From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: (77) error setting certificate file
Date: Sat, 26 Oct 2024 00:32:04 +0000
Message-ID: <351312.c2439083149@nixpkgs.nixlore.dev>
In-Reply-To: <351312@nixpkgs.nixlore.dev>
References: <351312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351312#issuecomment-2439083149
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A nodejs_22.src --check
```

works fine on NixOS Unstable, but apparently not on MacOS.
