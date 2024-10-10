From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal
Date: Thu, 10 Oct 2024 17:37:52 +0000
Message-ID: <347616.c2405692021@nixpkgs.nixlore.dev>
In-Reply-To: <347616@nixpkgs.nixlore.dev>
References: <347616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347616#issuecomment-2405692021
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also to reiterate that we are using CI checks wrong by marking them grey (skippable)

While the CI situation is bad and we should certainly improve it, I still don’t think it’s acceptable to merge a PR that has obvious CI failures even on Linux without checking the build yourself, and I wish you’d take responsibility for it rather than blaming the same CI that every other committer has to deal with. This isn’t a Darwin problem.
