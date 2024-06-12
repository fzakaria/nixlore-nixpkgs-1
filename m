From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-webui: 0.3.2 -> 0.3.3
Date: Wed, 12 Jun 2024 13:08:04 +0000
Message-ID: <319304.c2162968735@nixpkgs.nixlore.dev>
In-Reply-To: <319304@nixpkgs.nixlore.dev>
References: <319304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319304#issuecomment-2162968735
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff is fine, but the build is not... there's an issue with duplicated `orjson` dependency.
