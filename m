From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spyder python3.11.9 can't find spyder_kernels module
Date: Fri, 20 Sep 2024 11:15:36 +0000
Message-ID: <334077.c2363486217@nixpkgs.nixlore.dev>
In-Reply-To: <334077@nixpkgs.nixlore.dev>
References: <334077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334077#issuecomment-2363486217
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this should not happen when installing `pkgs.spyder`, which is what a normal user would do, right?
The user should not have to install python system-wide.

I would like to re-open this issue because of this, pinging the `spyder` maintainer here: @gebner
