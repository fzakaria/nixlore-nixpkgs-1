From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "treewide: remove usage of deprecated apple_sdk framework stubs"
Date: Mon, 21 Apr 2025 23:24:47 +0000
Message-ID: <400565.c2819693998@nixpkgs.nixlore.dev>
In-Reply-To: <400565@nixpkgs.nixlore.dev>
References: <400565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400565#issuecomment-2819693998
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin rework was announced [at the very top of the NixOS 24.11 release notes](https://nixos.org/manual/nixos/stable/release-notes#sec-release-24.11), pre‐announced in [a Discourse thread](https://discourse.nixos.org/t/on-the-future-of-darwin-sdks-or-how-you-can-stop-worrying-and-put-the-sdk-in-build-inputs/50574) months ahead, announced again on merge in the [unstable breaking changes announcement thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/65), elaborated upon [in its own thread](https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295), discussed extensively in the contributors, staging, and macOS Matrix rooms at the time, and documented extensively (including migration instructions) in [the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-darwin). Not to say that I expect everyone to know about it, since many people don’t pay attention to Darwin at all, but I don’t know how we could have possibly advertised it louder (other than adding a warning, which wasn’t possible in 24.11 as the migration path depends on all supported versions using the new pattern, and would anyway have broken CI/caused merge conflicts in the same way).
