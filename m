From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: clean up module
Date: Sat, 18 Nov 2023 14:18:35 +0000
Message-ID: <262133.c1817521332@nixpkgs.nixlore.dev>
In-Reply-To: <262133@nixpkgs.nixlore.dev>
References: <262133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262133#issuecomment-1817521332
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it worth adding a warning for users that have set `programs.screen.screenrc`, but haven't set `programs.screen.enable`? This would mean it wouldn't silently break for existing users who set screenrc, but fail to spot the screenrc mention in the release notes.
