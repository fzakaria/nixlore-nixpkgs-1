From: "positiveEV" <positiveEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovn: fix missing ovsdb binaries
Date: Fri, 10 Jan 2025 23:52:53 +0000
Message-ID: <372478.c2584929151@nixpkgs.nixlore.dev>
In-Reply-To: <372478@nixpkgs.nixlore.dev>
References: <372478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372478#issuecomment-2584929151
X-GitHub-Login: positiveEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Since we don't want to use the binaries from the openvswitch pkg, which I also think is the logical thing to do, I am going to try to include what is needed to run vswitchd and its ovsdb-server in the ovn pkg. 
So there is no need to backport it.
