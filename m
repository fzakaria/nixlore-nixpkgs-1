From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix checks by limiting build cores
Date: Sun, 04 May 2025 04:03:07 +0000
Message-ID: <403237.c2848990289@nixpkgs.nixlore.dev>
In-Reply-To: <403237@nixpkgs.nixlore.dev>
References: <403237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403237#issuecomment-2848990289
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like @DaveHau also still gets test failure under load. Maybe those flakey tests are not worth it and we could disable them everywhere and rely on upstream to do the testing.
