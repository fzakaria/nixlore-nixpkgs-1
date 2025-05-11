From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: disable two broken tests
Date: Sun, 11 May 2025 10:13:43 +0000
Message-ID: <403974.c2869670066@nixpkgs.nixlore.dev>
In-Reply-To: <403974@nixpkgs.nixlore.dev>
References: <403974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403974#issuecomment-2869670066
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this have been merged to master? `nodejs_latest` is set to `nodejs_24` in master, which is broken due to these failing tests.

This PR is in master. At the time, nodejs_24 was only present in staging-next
