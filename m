From: "Bestest-Coder" <Bestest-Coder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Fri, 16 Aug 2024 23:31:14 +0000
Message-ID: <285941.c2294447411@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2294447411
X-GitHub-Login: Bestest-Coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to get this to work for 4.2.2-stable, it compiles fine but once I run it I get an error saying "Unable to load .NET runtime, specifically hostfxr". I've run `make-deps` and checked the runtime dependencies, but it won't find it.
