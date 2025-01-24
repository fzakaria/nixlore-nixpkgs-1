From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.prophet: 1.1.5 -> 1.1.6, fix build
Date: Fri, 24 Jan 2025 13:14:22 +0000
Message-ID: <369207.c2612505030@nixpkgs.nixlore.dev>
In-Reply-To: <369207@nixpkgs.nixlore.dev>
References: <369207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369207#issuecomment-2612505030
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why eval was failing, src.rev should still be present even if only tag is supplied to fetchFromGitHub.

When `tag` was introduced, this was a known issue, for example `nix-update` had some bugs because `src.rev` being unavailable. I'm not sure why setting `tag` didn't set `rev` or if it has changed since.

Version bump was also done in https://github.com/NixOS/nixpkgs/pull/363952/commits/052f232f4513cab58107ab0c9d9e9bd3f49b8d66
