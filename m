From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.11.5 -> 0.12.1
Date: Sun, 19 Jan 2025 22:14:57 +0000
Message-ID: <375043.r2561102053@nixpkgs.nixlore.dev>
In-Reply-To: <375043@nixpkgs.nixlore.dev>
References: <375043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375043#pullrequestreview-2561102053
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the upstream diffs:

- https://github.com/brailcom/speechd/compare/0.11.5...0.12.0-rc1
- https://github.com/brailcom/speechd/compare/0.12.0-rc1...0.12.0-rc2
- https://github.com/brailcom/speechd/compare/0.12.0-rc2...0.12.0-rc3
- https://github.com/brailcom/speechd/compare/0.12.0-rc3...0.12.0-rc4

The only other significant changes I noticed are:

- addition of PipeWire support – probably not needed for now, libpulse is still recommended for clients by PipeWire IIRC
- addition of [Open JTalk](https://open-jtalk.sourceforge.net/) module – not currently packaged in Nixpkgs
