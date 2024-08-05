From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] grafana-loki: 3.0.0 -> 3.1.0
Date: Mon, 05 Aug 2024 07:34:31 +0000
Message-ID: <332418.c2268376386@nixpkgs.nixlore.dev>
In-Reply-To: <332418@nixpkgs.nixlore.dev>
References: <332418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332418#issuecomment-2268376386
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only [breaking change](https://github.com/grafana/loki/releases/tag/v3.1.0) looks non-critical to me:
>update helm chart to support distributed mode and 3.0

To me this backport is valuable because it fixes a memory leak:
https://github.com/grafana/loki/issues/13123
