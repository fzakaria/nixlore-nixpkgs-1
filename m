From: "raph-rc" <raph-rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espanso: from 2.1.8 -> 2.2.1
Date: Tue, 02 Apr 2024 20:23:08 +0000
Message-ID: <298530.c2033026869@nixpkgs.nixlore.dev>
In-Reply-To: <298530@nixpkgs.nixlore.dev>
References: <298530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298530#issuecomment-2033026869
X-GitHub-Login: raph-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pyrox0 sorry to bother you again. The automated checks seem to have failed ~as well as the `nix-build --attr pkgs.espanso.passthru.tests`~. I am unsure how to "cleanly list package outputs after merging". It seems that the error is a missing `cxxabi` attribute. Do you have any idea of where I should look to fix this? I could not find anything relevant online. Thanks so much for you help and time!

edit: the `nix-build` tests are passing, I just goofed.
