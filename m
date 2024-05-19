From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: fix assertion to actually execute, by moving it outside of mkIf.
Date: Sun, 19 May 2024 23:53:34 +0000
Message-ID: <312210.c2119458369@nixpkgs.nixlore.dev>
In-Reply-To: <312210@nixpkgs.nixlore.dev>
References: <312210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312210#issuecomment-2119458369
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thoughts on this being merged before the 24.05 cut?

* Con: It's technically a breaking change: any users with programs.screen.screenrc set and programs.screen.enable unset will see a failure
* Pro: It's helpful in fixing broken config.
* Pro: The assertion's purpose is to help NixOS 24.05 users.
