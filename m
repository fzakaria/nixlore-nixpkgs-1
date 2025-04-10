From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: reformat nix code blocks using `nixfmt-rfc-style`
Date: Thu, 10 Apr 2025 20:25:07 +0000
Message-ID: <397142.c2795081272@nixpkgs.nixlore.dev>
In-Reply-To: <397142@nixpkgs.nixlore.dev>
References: <397142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397142#issuecomment-2795081272
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is overall a good thing, but would prefer if the formatter ran at docs build time. Then it can throw an error if something is wrong and offer a devshell command to run impurely on the source. Only relying on CI will make for painful feedback cycles.
