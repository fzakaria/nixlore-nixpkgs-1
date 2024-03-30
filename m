From: "danieru-desu" <danieru-desu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Sat, 30 Mar 2024 07:28:39 +0000
Message-ID: <300055.c2027952966@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2027952966
X-GitHub-Login: danieru-desu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NightH4nter: Much to what @Aleksanaa said, `liblzma` isn't a shared library of `sshd` (edit: dangerous generalization, I should say in nixpkgs), the lack of output from the linked `detect.sh` is because:
> 
> > P.S. in the detect.sh script, the "set -eu" line plays a bad trick: it aborts the check if sshd is not actually linked to liblzma. ([from oss-sec thread](https://seclists.org/oss-sec/2024/q1/275))

sure. but i would assume other binaries linked against infected liblzma might be a subject to discussion
