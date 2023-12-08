From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: fix bin libmupdf.dylib loading on darwin
Date: Fri, 08 Dec 2023 15:10:43 +0000
Message-ID: <272807.c1847347779@nixpkgs.nixlore.dev>
In-Reply-To: <272807@nixpkgs.nixlore.dev>
References: <272807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272807#issuecomment-1847347779
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me!

```
nixpkgs on paperless-ngx-210-bump [$]
❯ nix build github:lilyinstarlight/nixpkgs/fix/mupdf-darwin-oopsie-woopsie#mupdf
[36.3 MiB DL] evaluating derivation 'github:lilyinstarlight/nixpkgs/fix/mupdf-darwin-oopsie-woopsie#mupd
                                                                                                    
nixpkgs on  paperless-ngx-210-bump [$] took 3m42s
❯ ./result-bin/bin/mutool -v
mutool version 1.23.5
```
