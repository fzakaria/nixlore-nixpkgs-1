From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_25: init at 2.25.2
Date: Tue, 12 Nov 2024 07:58:58 +0000
Message-ID: <355350.c2469831683@nixpkgs.nixlore.dev>
In-Reply-To: <355350@nixpkgs.nixlore.dev>
References: <355350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355350#issuecomment-2469831683
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things that need to be tested:

- [ ] nixpkgs-review on x86_64-linux
- [ ] nixpkgs-review on x86_64-darwin
- [ ] nixpkgs-review on aarch64-linux
- [ ] nixpkgs-review on aarch64-darwin
- [ ] passthru.tests
- [ ] Furthermore fallback-paths.nix needs to be updated (check update-all.sh or the README for how to do this.

I can probably run most of the reviews later on.
