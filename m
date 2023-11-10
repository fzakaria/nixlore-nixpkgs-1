From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: crun: kernel 6.1.59 breaks compatibility with crun < 1.9.2
Date: Fri, 10 Nov 2023 11:49:01 +0000
Message-ID: <266302.c1805599241@nixpkgs.nixlore.dev>
In-Reply-To: <266302@nixpkgs.nixlore.dev>
References: <266302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266302#issuecomment-1805599241
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is fixed in `podman v4.7.2` from `nixos-unstable` (as it's linked to `crun v1.11.1`).

No, it wasn't i still get errors from crun. More than that, running podman as root seems to be completely broken on nixos unstable for now.

`# podman run docker.io/library/alpine:latest`

`output: Error: OCI runtime error: crun: {"msg":"read from sync socket","level": "error", "time": "2023-11-10T11:46:47.000226Z"}"`
