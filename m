From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix hardeningCFlags
Date: Sun, 03 Nov 2024 20:04:16 +0000
Message-ID: <340586.c2453560113@nixpkgs.nixlore.dev>
In-Reply-To: <340586@nixpkgs.nixlore.dev>
References: <340586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340586#issuecomment-2453560113
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the variables used inside cc-wrapper were ever intended as an external interface and it surprises me that something was doing this. Also have no idea about swift, but you may get better information about what's going on by using the `NIX_DEBUG` env var.
