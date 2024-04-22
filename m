From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `google-chrome` rendering broken on wayland, version M124 (124.0.6367.60)
Date: Mon, 22 Apr 2024 20:19:43 +0000
Message-ID: <306010.c2070882400@nixpkgs.nixlore.dev>
In-Reply-To: <306010@nixpkgs.nixlore.dev>
References: <306010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306010#issuecomment-2070882400
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue. As a workaround, if you launch Chrome with `--ozone-platform=wayland` (assuming you are on wayland), it works just fine. Somehow, this is distinct from manually setting the ozone flag to wayland, but it's working in the meantime while we wait for an update
