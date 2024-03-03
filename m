From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: added passthru update script
Date: Sun, 03 Mar 2024 21:41:46 +0000
Message-ID: <292928.r1913127176@nixpkgs.nixlore.dev>
In-Reply-To: <292928@nixpkgs.nixlore.dev>
References: <292928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292928#pullrequestreview-1913127176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. validated `curl -s https://api.github.com/users/imadnyc|jq '{name,github:.login,githubId:.id}'` matches github info in maintainers

Reviewed-by: ghost <ghost@users.noreply.github.com>
