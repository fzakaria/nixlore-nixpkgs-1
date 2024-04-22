From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `google-chrome` rendering broken on wayland, version M124 (124.0.6367.60)
Date: Mon, 22 Apr 2024 14:35:24 +0000
Message-ID: <306010.c2069687068@nixpkgs.nixlore.dev>
In-Reply-To: <306010@nixpkgs.nixlore.dev>
References: <306010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306010#issuecomment-2069687068
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange and I do not maintain `google-chrome` but `chromium`.

The bug is known upstream (see https://issues.chromium.org/issues/329678163) and a fix is included in the `chromium` package (see https://github.com/NixOS/nixpkgs/pull/304768#issuecomment-2064528624).

Unfortunately users of the `google-chrome` package will have to wait until Google fixes the issue as patching a proprietary binary is not feasible.
