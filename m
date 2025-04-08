From: "evyatark2" <evyatark2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/radicale: broken PAM auth plugin
Date: Tue, 08 Apr 2025 09:07:20 +0000
Message-ID: <394829.c2785755082@nixpkgs.nixlore.dev>
In-Reply-To: <394829@nixpkgs.nixlore.dev>
References: <394829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394829#issuecomment-2785755082
X-GitHub-Login: evyatark2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can go ahead and implement this, I just need guidance on how to design the feature.

My idea is to introduce a `usePAM` option in the module that does all of my proposed ideas in the OP including pulling a dependency to `python3.pkgs.pam` meaning the default `pkgs.radicale` package will have PAM disabled by default.

Also if anyone has any objections to point (3) due to security considerations please let me know and if there is a better way to do it.
