From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages: get rid of uses of nose
Date: Sat, 27 Jul 2024 01:17:27 +0000
Message-ID: <326513.c2253691627@nixpkgs.nixlore.dev>
In-Reply-To: <326513@nixpkgs.nixlore.dev>
References: <326513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326513#issuecomment-2253691627
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry; I forgot that `arevdeps.nix` only does one level of reverse dependencies. So actually it’s relevant, and maybe some of the differences between the two might be due to the imprecision of my grep script. (But e.g. `aws-google-auth` is missing from @trofi’s list, and it definitely references `nose`. Not sure what’s going on there.)
