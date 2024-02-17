From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Sat, 17 Feb 2024 17:34:34 +0000
Message-ID: <288898.c1950264676@nixpkgs.nixlore.dev>
In-Reply-To: <288898@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#issuecomment-1950264676
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kashw2 Fixed. Had to add a few extra frameworks, handle ".app" paths and work around https://github.com/NixOS/nixpkgs/issues/19098. Checked on aarch64-darwin, but not x86_64-darwin.
