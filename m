From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Tue, 03 Jun 2025 19:49:04 +0000
Message-ID: <413357.r2893898119@nixpkgs.nixlore.dev>
In-Reply-To: <413357@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#pullrequestreview-2893898119
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you forget to update the hashes when you updated the version.
Please regenerate them and amend the commit.
Consider adding the [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) so this is catched early on.
