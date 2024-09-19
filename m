From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tools: start cleanup
Date: Thu, 19 Sep 2024 17:26:36 +0000
Message-ID: <343075.c2361786027@nixpkgs.nixlore.dev>
In-Reply-To: <343075@nixpkgs.nixlore.dev>
References: <343075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343075#issuecomment-2361786027
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main objective of the mentioned PR, was to avoid rebuilding system-path on every commit. Making the packages overridable was kind of a side mission.

I'm also very much in favour of this change by itself though, it's annoying when packages are not easily overridable.
