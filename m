From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Sun, 01 Dec 2024 22:59:11 +0000
Message-ID: <358025.c2510290939@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2510290939
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> JSON might be the right tool for the job, but that's not really why we're choosing it.

I don't see "avoiding formatting" as the reason to choose JSON.

I see auto-formatting as the prompt to have this discussion in the first place; but the reason to choose JSON is that it is a more appropriate language.

Even if JSON was also going to be auto-formatted, it would still be the better language. However, as things stand now there is little motivation to have data files auto-formatted, so hopefully that's a non-issue.
