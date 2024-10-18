From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 18 Oct 2024 19:09:43 +0000
Message-ID: <338264.c2423079684@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2423079684
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for forgetting about this. The ofborg failure looks like a build sandbox thing, maybe. The default setting on macOS (used by Hydra) is to leave it disabled, but ofborg uses the sandbox since it‘s building stuff from random users on the internet.
