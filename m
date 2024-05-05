From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glm: 0.9.9.8 -> 1.0.1, opensplat: 1.1.2 -> 1.1.3, fix frogatto's engine's build
Date: Sun, 05 May 2024 08:42:19 +0000
Message-ID: <308253.c2094688523@nixpkgs.nixlore.dev>
In-Reply-To: <308253@nixpkgs.nixlore.dev>
References: <308253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308253#issuecomment-2094688523
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to have worked, I have no idea why. Should I also change the other uses of CMAKE_CXX_FLAGS and CXXFLAGS to NIX_CFLAGS_COMPILE? [Edit:] Asked on matrix, it was said that in general, CMAKE_CXX_FLAGS is preferrable. So I'll leave things as is.
