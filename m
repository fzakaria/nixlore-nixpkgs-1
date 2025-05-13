From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.{idea,pycharm}-community-src: 2024.3.1.1 -> 2025.1.1.1, refactor
Date: Tue, 13 May 2025 12:08:53 +0000
Message-ID: <402057.r2836452311@nixpkgs.nixlore.dev>
In-Reply-To: <402057@nixpkgs.nixlore.dev>
References: <402057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402057#pullrequestreview-2836452311
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm unable to build pycharm-community-src or idea-community-src with this PR:

```
┏━ 2 Errors:
┃ error: builder for '/nix/store/z93mv2w5kyks0y1lid0qmwkv10flr3z8-jps-bootstrap-repository.drv' failed with exit code 1;
┃        last 6 log lines:
┃        > Buildfile: /nix/store/l8nx3bl19flgnvpnxfqv49pkc2c3vvqb-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml
┃        >
┃        > BUILD FAILED
┃        > /nix/store/l8nx3bl19flgnvpnxfqv49pkc2c3vvqb-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml:18: Directory /build/tmp creation was not successful for an unknown reason
┃        >
┃        > Total time: 0 seconds
┃        For full logs, run 'nix log /nix/store/z93mv2w5kyks0y1lid0qmwkv10flr3z8-jps-bootstrap-repository.drv'.
┃ error: builder for '/nix/store/iyrcnmklzsmrffv0526ji83bgqzzkjbf-jps-bootstrap-repository.drv' failed with exit code 1;
┃        last 6 log lines:
┃        > Buildfile: /nix/store/q0vjm92cgfnhrw42i2vs1nwwzxfv2bz9-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml
┃        >
┃        > BUILD FAILED
┃        > /nix/store/q0vjm92cgfnhrw42i2vs1nwwzxfv2bz9-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml:18: Directory /build/tmp creation was not successful for an unknown reason
┃        >
┃        > Total time: 0 seconds
┃        For full logs, run 'nix log /nix/store/iyrcnmklzsmrffv0526ji83bgqzzkjbf-jps-bootstrap-repository.drv'.
```

Can you make sure to also update the README on how to update the src IDEs?
