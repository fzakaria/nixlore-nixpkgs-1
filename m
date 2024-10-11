From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Fri, 11 Oct 2024 00:15:37 +0000
Message-ID: <334557.c2406264915@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2406264915
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I just deployed renovate and now my deployments take minutes to complete because activate-system is waiting for renovate to complete once. This is not acceptable.

one solution to that problem is to run the service on a timer that triggers a second after boot (if it already is not boot critical).
