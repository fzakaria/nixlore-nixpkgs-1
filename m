From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pynvml: refactor
Date: Wed, 06 Mar 2024 04:17:02 +0000
Message-ID: <293631.r1918713267@nixpkgs.nixlore.dev>
In-Reply-To: <293631@nixpkgs.nixlore.dev>
References: <293631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293631#pullrequestreview-1918713267
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

According to #293036 the cudatoolkit dep should be moved to checkInputs, but already addressed in that PR (although it'll have to be rebased).

Otherwise LGTM, thanks.

Reviewed-by: bcdarwin <bcdarwin@users.noreply.github.com>
