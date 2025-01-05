From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.websockets: disable failing test
Date: Sun, 05 Jan 2025 20:05:25 +0000
Message-ID: <371123.c2571736760@nixpkgs.nixlore.dev>
In-Reply-To: <371123@nixpkgs.nixlore.dev>
References: <371123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371123#issuecomment-2571736760
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved the relevant stuff into disabledTests and preCheck. Overriding `patchPhase` is a bad idea anyway...
