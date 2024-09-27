From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd service fails to start on unstable
Date: Fri, 27 Sep 2024 17:07:19 +0000
Message-ID: <344901.c2379716723@nixpkgs.nixlore.dev>
In-Reply-To: <344901@nixpkgs.nixlore.dev>
References: <344901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344901#issuecomment-2379716723
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's pretty confusing, it seems like you're missing `/run` or `/var/run`. I'd try to run `ls -l /; ls -l /var/run; ls -l /run` in nscd's `preStart` script to make sure the filesystems are here.
