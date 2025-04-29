From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: 0.9.36 -> 0.9.38
Date: Tue, 29 Apr 2025 16:26:32 +0000
Message-ID: <401550.c2839518917@nixpkgs.nixlore.dev>
In-Reply-To: <401550@nixpkgs.nixlore.dev>
References: <401550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401550#issuecomment-2839518917
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I don't think that will work as I imagine the file won't be created on the users' machines. Let's just wrap the executable, then.

Hm but we would have to wrap `pnpm` not `readest`, no? That is if I understand correctly that the telemetry belongs to building not executing.
