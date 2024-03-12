From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {qalculate-{qt,gtk},libqalculate}: 4.9.0 -> 5.0.0
Date: Tue, 12 Mar 2024 15:02:33 +0000
Message-ID: <295063.c1991862436@nixpkgs.nixlore.dev>
In-Reply-To: <295063@nixpkgs.nixlore.dev>
References: <295063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295063#issuecomment-1991862436
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A hash mismatch was observed by ofborg for `libqalculate.src`, quoting:

```
error: hash mismatch in fixed-output derivation '/nix/store/xhpg4hjq0hpdqsf0xgmccf6rqby0km65-source.drv':
         specified: sha256-ASI/AI9NLjoO9r1oEtU9MtTvfjgNwiSmPjfl0a4L0a0=
            got:    sha256-VhaGgtSU6+7eMY7ksQMpybmt2JBI80Nwgu7PCKrTorA=
```

Indeed upstream forced pushed to the tag 7 hours ago - after the PR was opened.
