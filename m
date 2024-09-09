From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 11.2.0 -> 11.1.5
Date: Mon, 09 Sep 2024 04:41:22 +0000
Message-ID: <340465.c2337100708@nixpkgs.nixlore.dev>
In-Reply-To: <340465@nixpkgs.nixlore.dev>
References: <340465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340465#issuecomment-2337100708
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should fix this in nix-update-script, not nixpkgs-update. Update scripts shouldn't be recommending downgrades.
