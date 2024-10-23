From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Init deno language support
Date: Wed, 23 Oct 2024 02:28:50 +0000
Message-ID: <326003.c2430695127@nixpkgs.nixlore.dev>
In-Reply-To: <326003@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003#issuecomment-2430695127
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean this should be in a hook like the others (pnpm,yarn), I am  planning to make a hook for deno but I think this should not have to be needed for a builder as hook basicly give you the overrides of what the hook does and it's just generally much better than a builder.
