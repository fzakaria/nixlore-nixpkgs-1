From: "Prunkles" <Prunkles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add `/` before `base_address` for better nuget implementation support
Date: Mon, 08 Jan 2024 11:01:11 +0000
Message-ID: <277702.c1880786107@nixpkgs.nixlore.dev>
In-Reply-To: <277702@nixpkgs.nixlore.dev>
References: <277702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277702#issuecomment-1880786107
X-GitHub-Login: Prunkles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how to properly test it, as it relies on a different NuGet source. But I tested it locally with my private repo and private NuGet source, and it seems to work now
