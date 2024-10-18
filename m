From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Fri, 18 Oct 2024 21:53:44 +0000
Message-ID: <320396.c2423292390@nixpkgs.nixlore.dev>
In-Reply-To: <320396@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#issuecomment-2423292390
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's up with the aarch64-darwin check, but this derivation doesn't declare darwin support anyway.

I finally got this working again last night by overriding upstream's pinned transitive dependencies to get a version supported by Flutter 3.24.
