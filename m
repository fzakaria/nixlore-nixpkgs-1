From: "th3voic3" <th3voic3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: dockerd randomly segfaults
Date: Sat, 29 Mar 2025 21:15:52 +0000
Message-ID: <392815.c2764245746@nixpkgs.nixlore.dev>
In-Reply-To: <392815@nixpkgs.nixlore.dev>
References: <392815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392815#issuecomment-2764245746
X-GitHub-Login: th3voic3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue for a while and what worked for me was downgrading docker by using
pkgs-docker-2750.url = "github:NixOS/nixpkgs?rev=5757bbb8bd7c0630a0cc4bb19c47e588db30b97c";
