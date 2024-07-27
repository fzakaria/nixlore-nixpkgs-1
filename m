From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sat, 27 Jul 2024 14:44:32 +0000
Message-ID: <318226.c2254168067@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254168067
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m happy with this approach. The cross stuff upstream in CMake seems potentially promising but likely not fully aligned to our needs. I support this as a simple, light solution that keeps full compatibility with standard CMake semantics. We can always revisit later if we figure out a nicer way or come up with something that can be upstreamed.

I can hit the merge button on this when you think it’s ready. @SomeoneSerge Are you planning to review #324545?
