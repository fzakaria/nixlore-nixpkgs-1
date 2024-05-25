From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sat, 25 May 2024 15:16:55 +0000
Message-ID: <314450.rc1614728165@nixpkgs.nixlore.dev>
In-Reply-To: <314450.rc1614577879@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev> <314450.rc1614577879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#discussion_r1614728165
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix

I would say it's nice to have option. It should be enabled by default, but I think it's a good idea to give the choice to not use the Web UI if someone just wants to use `koboldcpp` as an API instance
