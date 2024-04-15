From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: add cloudHypervisorSupport
Date: Mon, 15 Apr 2024 14:10:49 +0000
Message-ID: <297475.r2001231909@nixpkgs.nixlore.dev>
In-Reply-To: <297475@nixpkgs.nixlore.dev>
References: <297475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297475#pullrequestreview-2001231909
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good to go except for a potential abort situation, it needs to be a catchable, thus, a throw.
