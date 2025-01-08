From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icloudpd: 1.25.0 -> 1.25.1
Date: Wed, 08 Jan 2025 00:30:43 +0000
Message-ID: <371371.c2576478287@nixpkgs.nixlore.dev>
In-Reply-To: <371371@nixpkgs.nixlore.dev>
References: <371371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371371#issuecomment-2576478287
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build, because the version they declare for setuptools changed, so our `substitute` to fix it no longer matches.
