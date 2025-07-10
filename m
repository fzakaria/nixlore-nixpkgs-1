From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dufs: re-enable darwin tests again
Date: Thu, 10 Jul 2025 08:09:19 +0000
Message-ID: <423884.c3056228620@nixpkgs.nixlore.dev>
In-Reply-To: <423884@nixpkgs.nixlore.dev>
References: <423884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423884#issuecomment-3056228620
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the build *seems* to be stuck at:

```
[2/0/3 built, 0.0 MiB DL] building dufs-0.43.0 (checkPhase):    Compiling dufs v0.43.0 (/private/tmp/nix-build-dufs-0.43.0.drv-0/source)
```

I will keep it running a bit longer, because there is much concurrent activity right now, but I think there actually still is an issue.

Edit: Seems to continue now.
