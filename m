From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Fri, 17 Jan 2025 12:32:19 +0000
Message-ID: <373234.c2598267818@nixpkgs.nixlore.dev>
In-Reply-To: <373234@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#issuecomment-2598267818
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage but why are the darwin build failures acceptable?

Yes, in particular, the `ollama` failure on `aarch64-darwin` does not occur when building outside of the sandbox. Also, it was not brought by this PR.
