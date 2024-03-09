From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python311Packages.astropy` build failure on x86_64-linux as of `b046a814`
Date: Sat, 09 Mar 2024 03:57:25 +0000
Message-ID: <294392.c1986718271@nixpkgs.nixlore.dev>
In-Reply-To: <294392@nixpkgs.nixlore.dev>
References: <294392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294392#issuecomment-1986718271
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/samuela/nixpkgs-upkeep/actions/runs/8210515817/job/22458103572#step:12:19879 may be the problematic line. Looks like a flaky test, we should prob disable it.
