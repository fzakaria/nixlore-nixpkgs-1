From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium breaks (doesn't function) on Nixpkgs 23.11
Date: Fri, 12 Apr 2024 23:47:25 +0000
Message-ID: <303702.c2052703035@nixpkgs.nixlore.dev>
In-Reply-To: <303702@nixpkgs.nixlore.dev>
References: <303702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303702#issuecomment-2052703035
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a known electron issue for electron <28, known to be solved by deleting `~/.config/<program>/GPUCache` (or wherever the GPUCache folder would be located)

Is it Nixpkgs-specific? I wonder if we should document it in Nixpkgs Manual.
