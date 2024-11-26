From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-docs: init at 2.8.8
Date: Tue, 26 Nov 2024 15:18:48 +0000
Message-ID: <359102.c2501113737@nixpkgs.nixlore.dev>
In-Reply-To: <359102@nixpkgs.nixlore.dev>
References: <359102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359102#issuecomment-2501113737
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be difficult to use on stable releases

It would be impossible to use on stable releases, unless maybe `cache.nixos.org` gets the download in time and it is served from there from then on. I don't know if that would happen for an `unfree` download like this

I don't know if there is a system for including a derivation in unstable only, but having a permanently broken derivation in a stable release would be an unfortunate situation. Anyhow, I am not a committer, so that is not my decision to make
