From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: robo3t: fails to launch
Date: Thu, 20 Feb 2025 10:54:31 +0000
Message-ID: <383610.c2671145464@nixpkgs.nixlore.dev>
In-Reply-To: <383610@nixpkgs.nixlore.dev>
References: <383610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383610#issuecomment-2671145464
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`robo3t` is very old software, their last commit was 3 years ago. I'm not sure it's worth the effort to make this work. Probably we'd better remove the package.

I suggest `mongodb-compass` as an alternative.
