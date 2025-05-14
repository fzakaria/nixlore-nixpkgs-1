From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: fix cross build
Date: Wed, 14 May 2025 07:05:13 +0000
Message-ID: <397033.c2878954942@nixpkgs.nixlore.dev>
In-Reply-To: <397033@nixpkgs.nixlore.dev>
References: <397033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397033#issuecomment-2878954942
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I probably need the right rustc target, not `stdenv.hostPlatform.config`
