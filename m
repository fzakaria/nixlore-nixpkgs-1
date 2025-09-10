From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revbank: init at 10.6.1
Date: Wed, 10 Sep 2025 20:51:01 +0000
Message-ID: <423758.c3276482437@nixpkgs.nixlore.dev>
In-Reply-To: <423758@nixpkgs.nixlore.dev>
References: <423758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423758#issuecomment-3276482437
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also when I try to run it, I get this:

```
Can't open '/nix/store/lgs969na8cqf4979g57dxl31x7967jbg-perl5.40.0-RevBank-10.6.0/bin/data/plugins' for reading: 'No such file or directory' at /nix/store/lgs969na8cqf4979g57dxl31x7967jbg-perl5.40.0-RevBank-10.6.0/lib/perl5/site_perl/5.40.0/RevBank/FileIO.pm line 94
```
is that expected?
