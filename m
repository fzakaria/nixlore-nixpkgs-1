From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.markdownify: 0.14.1 -> 1.1.0
Date: Thu, 20 Mar 2025 08:52:31 +0000
Message-ID: <387974.r2701744917@nixpkgs.nixlore.dev>
In-Reply-To: <387974@nixpkgs.nixlore.dev>
References: <387974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387974#pullrequestreview-2701744917
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Incompatible with python3Packages.markitdown: https://github.com/microsoft/markitdown/pull/1069.  IMHO markitdown should be updated upstream to accommodate its core dependency, until when it should be marked as broken.  With its sell-your-soul CLA and dependencies that are thin clients to proprietary spyware SaaSS, I refuse to touch it even with a 3-meter pole.

CC @drupol.
