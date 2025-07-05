From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] change kube-scheduler and kube-controller-manager default port to 10259 and 10257
Date: Sat, 05 Jul 2025 12:53:49 +0000
Message-ID: <380811.r2990006007@nixpkgs.nixlore.dev>
In-Reply-To: <380811@nixpkgs.nixlore.dev>
References: <380811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380811#pullrequestreview-2990006007
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution! And sorry that it slipped under the radar.

Please add a `mkRenamedOptionModule` for the `port` -> `securePort` option rename. And a rel note for the change of default port numbers. Then it should be good to go :)
