From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motif: fix and enable strictDeps, fix cross build
Date: Mon, 27 Jan 2025 13:14:31 +0000
Message-ID: <375381.c2615733574@nixpkgs.nixlore.dev>
In-Reply-To: <375381@nixpkgs.nixlore.dev>
References: <375381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375381#issuecomment-2615733574
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I investigated some more and actually fixed the cross build. It is a bit hacky but similar stuff is done in other packages too.
