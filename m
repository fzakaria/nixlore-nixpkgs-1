From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add coreutils, gnugrep in wrapper for some scripts of firejail
Date: Mon, 15 Apr 2024 14:29:36 +0000
Message-ID: <304254.c2057000947@nixpkgs.nixlore.dev>
In-Reply-To: <304254@nixpkgs.nixlore.dev>
References: <304254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304254#issuecomment-2057000947
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 304254` built and tested successfully on x86-linux.

I'm getting 
```
$ soffice                                                                                                  
javaldx: Could not find a Java Runtime Environment!
Warning: failed to read path from javaldx
```

but i get the same when running the present package from nixos-unstable, so this PR doesn't introduce this warning.
