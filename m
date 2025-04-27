From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var, remove treewide duplication"
Date: Sun, 27 Apr 2025 17:16:08 +0000
Message-ID: <389943.c2833555082@nixpkgs.nixlore.dev>
In-Reply-To: <389943@nixpkgs.nixlore.dev>
References: <389943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389943#issuecomment-2833555082
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this mean that
`--enable-features=WaylandWindowDecorations --enable-features=WebRTCPipeWireCapturer`
would be equivalent to
`--enable-features=WebRTCPipeWireCapturer`
and not
`--enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer`
?

Can't test it right now. Hopefully it's not the case...
