From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Sat, 21 Jun 2025 13:29:06 +0000
Message-ID: <418499.c2993585174@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#issuecomment-2993585174
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would pinning raysession to 3.12 cause python313Packages.pyliblo to either not exist or succeed compilation?

No of course not.



> I am making this PR because for some reason pyliblo’s build failure is causing system rebuilds to fail even for people who don’t depend on it.

Those people must be using something that depends on pybliblo, which can only be raysession or carla. So fixing those two is sufficient.
