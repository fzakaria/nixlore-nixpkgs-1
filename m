From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: Workaround Hydra darwin build problem
Date: Thu, 07 Nov 2024 18:41:55 +0000
Message-ID: <354192.c2462968855@nixpkgs.nixlore.dev>
In-Reply-To: <354192@nixpkgs.nixlore.dev>
References: <354192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354192#issuecomment-2462968855
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Swift pinned Ninja 1.11 for unrelated reasons: https://github.com/swiftlang/swift/pull/72989.

Perhaps we need a proper `ninja_1_11` package for now? :(
