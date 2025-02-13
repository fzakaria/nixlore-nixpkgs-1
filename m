From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cramjam: 2.8.3 -> 2.9.1-unstable-2025-01-04
Date: Thu, 13 Feb 2025 10:46:38 +0000
Message-ID: <381445.c2656203117@nixpkgs.nixlore.dev>
In-Reply-To: <381445@nixpkgs.nixlore.dev>
References: <381445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381445#issuecomment-2656203117
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end the `fetchpatch` approach did not work (`Cargo.toml` conflicts).
Hence, I updated to the latest commit on master.
