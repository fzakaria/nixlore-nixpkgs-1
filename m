From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.11] stdenv: substituteStream: deprecate --replace in favor of --replace-{fail,warn,quiet}
Date: Wed, 28 Feb 2024 23:00:22 +0000
Message-ID: <292069.r1907608939@nixpkgs.nixlore.dev>
In-Reply-To: <292069@nixpkgs.nixlore.dev>
References: <292069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292069#pullrequestreview-1907608939
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Functionality LGTM, but I'm not sure if we should backport the release note and deprecation warning. 

This is technically not a 23.11 _deprecation_, it is support for future behavior on unstable and 24.05, analogous to [`__future__`](https://docs.python.org/3/library/__future__.html) in python
