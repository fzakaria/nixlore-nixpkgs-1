From: "niklash3" <niklash3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-identity-broker: fix runtime link errors, add sensible JVM memory & GC-options
Date: Tue, 03 Jun 2025 06:20:28 +0000
Message-ID: <413017.c2933650000@nixpkgs.nixlore.dev>
In-Reply-To: <413017@nixpkgs.nixlore.dev>
References: <413017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413017#issuecomment-2933650000
X-GitHub-Login: niklash3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that enrolling works now (when also using `intune-portal` from https://github.com/NixOS/nixpkgs/pull/413038).

I tested with nixpkgs rev: `910796cabe436259a29a72e8d3f5e180fc6dfacc`
