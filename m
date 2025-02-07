From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] tor: 0.4.8.13 -> 0.4.8.14
Date: Fri, 07 Feb 2025 20:19:35 +0000
Message-ID: <380187.c2644047569@nixpkgs.nixlore.dev>
In-Reply-To: <380187@nixpkgs.nixlore.dev>
References: <380187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380187#issuecomment-2644047569
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update addresses a currently exploited denial-of-service vulnerability in the hidden service directory implementation, as detailed in [this paper](https://dl.acm.org/doi/10.1145/3589334.3645591).
