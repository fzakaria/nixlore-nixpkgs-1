From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isa-l: fix darwin aarch64 build
Date: Mon, 24 Jun 2024 09:54:37 +0000
Message-ID: <321482.c2186093314@nixpkgs.nixlore.dev>
In-Reply-To: <321482@nixpkgs.nixlore.dev>
References: <321482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321482#issuecomment-2186093314
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be targeting `staging` branch? Seems like this PR is causing a mass rebuild on Linux...
