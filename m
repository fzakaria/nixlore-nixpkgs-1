From: "mrkline" <mrkline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.12.0 -> 8.12.1
Date: Thu, 13 Feb 2025 18:40:17 +0000
Message-ID: <381673.c2657438969@nixpkgs.nixlore.dev>
In-Reply-To: <381673@nixpkgs.nixlore.dev>
References: <381673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381673#issuecomment-2657438969
X-GitHub-Login: mrkline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to get this backported to 24.11 as well - anything using Basic HTTP auth (e.g., Cachix) via curl has been broken since the 8.11.1 bump in December.
