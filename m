From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Thu, 14 Dec 2023 20:10:34 +0000
Message-ID: <273641.r1782640907@nixpkgs.nixlore.dev>
In-Reply-To: <273641@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#pullrequestreview-1782640907
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh, just realized, that the non `x86_64-linux` builds are failing.
Maybe `aarch64` is just not supported.
And `darwin` seems like it has some custom build instructions.
I'll look into it, but if we can't find a solution, `meta.platforms` should be set to only `x86_64-linux`
