From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smoked-salmon: init at 0.9.6
Date: Sat, 01 Nov 2025 12:33:31 +0000
Message-ID: <416926.c3476342738@nixpkgs.nixlore.dev>
In-Reply-To: <416926@nixpkgs.nixlore.dev>
References: <416926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416926#issuecomment-3476342738
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is currently a build failure for `cambia`: https://hydra.nixos.org/build/310529102. Causing this build to fail as well. As far as I can tell the source repo hasn't change since the initial commit, nor has the package definition. 

On an ubuntu VM it is still possible to build the `cambia` npm package. I'm not that experience with npm builds, but maybe the initial merge was already broken?
