From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Sun, 18 May 2025 07:25:27 +0000
Message-ID: <361155.c2888826588@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#issuecomment-2888826588
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are in the src if fetchFromGithub is used, but that threw a bunch of GCC errors about missing header files.\n\nIf there was some way to grab the raw files from github for the tests and put them in place in the build location I bet both tests would pass.

That would be relatively easy to do. But it is concerning that the release tarball contains additional files. Does the upstream repository contain a script that builds the release package?
