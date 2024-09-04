From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2411: improve wording of macOS version warning
Date: Wed, 04 Sep 2024 22:28:59 +0000
Message-ID: <339587.c2330261818@nixpkgs.nixlore.dev>
In-Reply-To: <339587@nixpkgs.nixlore.dev>
References: <339587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339587#issuecomment-2330261818
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was mostly accidental, honestly. In the past the SDK version and deployment target were bumped more regularly, but it stalled out due to maintainer resources until the release of Apple Silicon machines, and the status quo on `x86_64-darwin` stuck. We’re not sure if anyone was actually using these old versions, but I’m happy if we were able to help people stuck on old Mac hardware, and hopefully we can continue to do so through the OpenCore Legacy Patcher or NixOS. Going forward we’re likely to drop support for versions on a more regular cadence again, synchronized between `aarch64-darwin` and `x86_64-darwin`.
