From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacectl: 1.14.3 -> 1.14.4
Date: Sat, 12 Jul 2025 00:24:55 +0000
Message-ID: <422411.c3064384500@nixpkgs.nixlore.dev>
In-Reply-To: <422411@nixpkgs.nixlore.dev>
References: <422411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422411#issuecomment-3064384500
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for me it fails for both darwin platforms... even though ofborg builds fine. Is this a sandbox issue?

I'm thinking this is a sandboxing issue. I may have to tweak my configs to enable this by default on my darwin machines. I'm happy to use Ofborg as the source of truth here and merge this. Thanks for the second set of eyes
