From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neocmakelsp: miss dependency cmake
Date: Tue, 10 Jun 2025 16:38:48 +0000
Message-ID: <414811.c2959952051@nixpkgs.nixlore.dev>
In-Reply-To: <414811@nixpkgs.nixlore.dev>
References: <414811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414811#issuecomment-2959952051
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in #414872, we probably shouldn't tie neocmakelsp to the one specific version of cmake that it would be bundled with in nixpkgs, and instead allow the user to decide on the cmake executable to be used by neocmakelsp.
