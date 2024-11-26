From: "lylythechosenone" <lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-docs: init at 2.8.8
Date: Tue, 26 Nov 2024 17:21:44 +0000
Message-ID: <359102.c2501524712@nixpkgs.nixlore.dev>
In-Reply-To: <359102@nixpkgs.nixlore.dev>
References: <359102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359102#issuecomment-2501524712
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the force-push, I'm having git troubles. Your concerns should be fixed now.

> It would be impossible to use on stable releases

Impossible at least some of the time, yes.

> unless maybe cache.nixos.org gets the download in time and it is served from there from then on

This would be a nice solution, but the licensing concerns are a problem. That's one of the options I'm discussing with them.

> having a permanently broken derivation in a stable release would be an unfortunate situation

I agree. I'd very much like for this to be a temporary bodge until a proper solution can be found. (At that point, I will implement it and create a new PR.)
