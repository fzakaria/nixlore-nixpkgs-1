From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Tue, 04 Mar 2025 15:52:20 +0000
Message-ID: <385341.c2698115618@nixpkgs.nixlore.dev>
In-Reply-To: <385341@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#issuecomment-2698115618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not see an issue with duplicating a tar --extract in a handful of places until then.

Due to more and more errors we will copy that pattern more and more needlessly around. Probably as worse.

I see how I get get update script into shape. I probably just replace the hashes by hand and hope it works because running it takes ages.
