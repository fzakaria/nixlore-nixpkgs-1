From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libapparmor (`armv7l` cross)
Date: Sat, 10 May 2025 07:01:39 +0000
Message-ID: <405780.c2868564121@nixpkgs.nixlore.dev>
In-Reply-To: <405780@nixpkgs.nixlore.dev>
References: <405780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405780#issuecomment-2868564121
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this is weird python m4 stuff: https://gitlab.com/apparmor/apparmor/-/blob/master/libraries/libapparmor/m4/ac_python_devel.m4?ref_type=heads#L180-188
Not quite sure how to fix....
