From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-web: 1.1.10 -> 1.1.100-unstable-2024-10-21
Date: Tue, 22 Oct 2024 17:50:25 +0000
Message-ID: <350275.c2429898012@nixpkgs.nixlore.dev>
In-Reply-To: <350275@nixpkgs.nixlore.dev>
References: <350275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350275#issuecomment-2429898012
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like django stopped using pytz and started using python's zoneinfo, but graphite-web is still testing against a 3.x version of django so tests passing upstream.
