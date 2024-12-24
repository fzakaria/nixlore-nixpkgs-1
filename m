From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gallery-dl: move to by-name, tweak, 1.28.1 -> 1.28.2
Date: Tue, 24 Dec 2024 11:56:16 +0000
Message-ID: <367218.c2561041862@nixpkgs.nixlore.dev>
In-Reply-To: <367218@nixpkgs.nixlore.dev>
References: <367218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367218#issuecomment-2561041862
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: You can have all builds results be in the same message, https://github.com/Mic92/nixpkgs-review?tab=readme-ov-file#review-changes-for-other-operating-systemsarchitectures

I fixed that. Each workflow generates a report artifact and in the end there is a workflow that joins them. Doing this using nixpkgs-review native system would require me to setup remote builders for a dispatcher workflow, and also networking between them by consequence. That way the architecture doesn't become too complex.
