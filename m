From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] thunderbird-latest: 138.0.1 -> 139.0.2
Date: Tue, 24 Jun 2025 07:18:34 +0000
Message-ID: <418647.c2999119955@nixpkgs.nixlore.dev>
In-Reply-To: <418647@nixpkgs.nixlore.dev>
References: <418647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418647#issuecomment-2999119955
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, but I can't start it on my 25.05 system.  Apparently it's trying to load gvfs stuff impurely and it's too new for it
```
Failed to load module: /nix/store/.../lib/gio/modules/libgvfsdbus.so
```

I expect it should work on 24.11 systems, at least.
