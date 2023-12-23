From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_16: init at 1.16.0
Date: Sat, 23 Dec 2023 14:04:02 +0000
Message-ID: <276085.c1868300893@nixpkgs.nixlore.dev>
In-Reply-To: <276085@nixpkgs.nixlore.dev>
References: <276085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276085#issuecomment-1868300893
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per https://hexdocs.pm/elixir/1.16.0/compatibility-and-deprecations.html , upstream support for 1.10 and 1.11 has been dropped but are still declared here in nixpkgs. Should I remove those as well?

Yes, if upstream has dropped support than we should as well.
