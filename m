From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure dut to gettext 0.25: libgpod
Date: Sun, 13 Jul 2025 21:54:52 +0000
Message-ID: <424928.c3067322373@nixpkgs.nixlore.dev>
In-Reply-To: <424928@nixpkgs.nixlore.dev>
References: <424928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424928#issuecomment-3067322373
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't how many people in the wild are using iPod with Strawberry, but considering the maintenance status of libgpod (last update in 2015), I think drop the dependency would be better for future maintainability.
