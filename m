From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.elevenlabs: fix meta.changelog
Date: Sun, 08 Dec 2024 14:27:41 +0000
Message-ID: <362692.c2526065940@nixpkgs.nixlore.dev>
In-Reply-To: <362692@nixpkgs.nixlore.dev>
References: <362692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362692#issuecomment-2526065940
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Depending on the src's tag is a weird pattern though when the version is readily available.

Quite the opposite. Some upstreams change from `v${version}` to `version` as you can see in this case and only having to update it in one place is a good thing.
