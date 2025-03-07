From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnetcdf: init at 1.14.0
Date: Fri, 07 Mar 2025 04:49:39 +0000
Message-ID: <386926.c2705523897@nixpkgs.nixlore.dev>
In-Reply-To: <386926@nixpkgs.nixlore.dev>
References: <386926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386926#issuecomment-2705523897
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also test failure on aarch64-linux:
```
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
```
And darwin:
```
./seq_runs.sh: line 24: 91423 Killed: 9               ${TESTSEQRUN} ./nf90_test -d ${TESTOUTDIR}
```
