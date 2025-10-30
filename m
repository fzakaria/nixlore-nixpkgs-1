From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2024.8.5191 -> 2025.0.5296
Date: Thu, 30 Oct 2025 07:29:01 +0000
Message-ID: <411943.c3466449268@nixpkgs.nixlore.dev>
In-Reply-To: <411943@nixpkgs.nixlore.dev>
References: <411943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411943#issuecomment-3466449268
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it's not in there!!!

```
❯ ll /nix/store/33vb8c9qx0yyxf9l9a3sr10xpn1bnawl-aws-workspaces-2025.0.5296-fhsenv-rootfs/usr/lib64/libavcodec.so.61
"/nix/store/33vb8c9qx0yyxf9l9a3sr10xpn1bnawl-aws-workspaces-2025.0.5296-fhsenv-rootfs/usr/lib64/libavcodec.so.61": No such file or directory (os error 2)
```

Trying to add `ffmpeg` and trying again... IT WORKED !!!

Now going to check if adding `ffmpeg` is needed, perhaps just the libs are enough
