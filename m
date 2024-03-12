From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domination: make deterministic and clean up
Date: Tue, 12 Mar 2024 01:43:27 +0000
Message-ID: <294968.c1989762937@nixpkgs.nixlore.dev>
In-Reply-To: <294968@nixpkgs.nixlore.dev>
References: <294968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294968#issuecomment-1989762937
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be better to wait come up with a robust enough hook in https://github.com/NixOS/nixpkgs/pull/294516/files instead of always just using `substituteInPlace`, drafting for now
