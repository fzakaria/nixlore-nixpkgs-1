From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune3d: 1.0.0 -> 1.1.0
Date: Thu, 02 May 2024 19:30:18 +0000
Message-ID: <308264.r2036726383@nixpkgs.nixlore.dev>
In-Reply-To: <308264@nixpkgs.nixlore.dev>
References: <308264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308264#pullrequestreview-2036726383
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ACK

```
jue@baxxter ~> nix build github:r-ryantm/nixpkgs/ade937d2834f4746bc42efcb324769e553edc2f6#dune3d
jue@baxxter ~> ls -la /nix/store/m7071knyxgjjr5grljpyyv6rqxmhikdm-dune3d-1.1.0

total 7776
dr-xr-xr-x    4 root root      4096  1. Jan 1970  .
drwxrwxr-t 7936 root nixbld 7942144  2. Mai 21:28 ..
dr-xr-xr-x    2 root root      4096  1. Jan 1970  bin
dr-xr-xr-x    5 root root      4096  1. Jan 1970  share
jue@baxxter ~> ls -la /nix/store/m7071knyxgjjr5grljpyyv6rqxmhikdm-dune3d-1.1.0/bin

total 10624
dr-xr-xr-x 2 root root     4096  1. Jan 1970  .
dr-xr-xr-x 4 root root     4096  1. Jan 1970  ..
-r-xr-xr-x 1 root root    20056  1. Jan 1970  dune3d
-r-xr-xr-x 1 root root 10847680  1. Jan 1970  .dune3d-wrapped
jue@baxxter ~> /nix/store/m7071knyxgjjr5grljpyyv6rqxmhikdm-dune3d-1.1.0/bin/dune3d 
```

Reviewed-by: jue89 <jue89@users.noreply.github.com>
