From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: don't evaluate packages marked as broken
Date: Thu, 22 May 2025 21:42:00 +0000
Message-ID: <409867.c2902638251@nixpkgs.nixlore.dev>
In-Reply-To: <409867@nixpkgs.nixlore.dev>
References: <409867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409867#issuecomment-2902638251
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We really can't expect packages that are marked as broken to evaluate, and *especially* not on unsupported platforms.

But isn't that what CI currently checks?
