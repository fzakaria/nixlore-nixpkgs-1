From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: keep unsupported attributes, mark unsupported, explain why
Date: Mon, 13 Nov 2023 17:18:03 +0000
Message-ID: <266475.c1808624076@nixpkgs.nixlore.dev>
In-Reply-To: <266475@nixpkgs.nixlore.dev>
References: <266475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266475#issuecomment-1808624076
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not blocking anything. Just had this thought since I’ve seen this pattern around as I’ve been rewriting `cuda-modules`. It could simplify things internally and perhaps make it easier for users to try out officially unsupported combinations without needing to do a number of deep overrides — I mean, assuming that’s something we’d want to let them do!
