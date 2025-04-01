From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: doesn't work for cross compiling
Date: Tue, 01 Apr 2025 20:50:11 +0000
Message-ID: <394625.c2770653009@nixpkgs.nixlore.dev>
In-Reply-To: <394625@nixpkgs.nixlore.dev>
References: <394625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394625#issuecomment-2770653009
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, using `${package}/bin/x` to run something in a phase is always wrong, this is not specific to pnpm. Just the command, but with `package` in nativeBuildInputs, is correct.
