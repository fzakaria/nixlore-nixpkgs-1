From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package readd request: Logseq
Date: Wed, 12 Mar 2025 14:24:16 +0000
Message-ID: <389011.c2718073334@nixpkgs.nixlore.dev>
In-Reply-To: <389011@nixpkgs.nixlore.dev>
References: <389011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389011#issuecomment-2718073334
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory [this](https://gist.github.com/dtomvan/bb4890181b81284f938f6eb21d2219bc) should still work. It does mention that "graphs will not sync without matching upstream's major electron version", so we'd probably need electron 35 for this instead of settling for 34 for now. But of course this just isn't from source, which is a shame.
