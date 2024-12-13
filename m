From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildInLinuxVM: switch from 9p to virtiofs
Date: Fri, 13 Dec 2024 15:48:30 +0000
Message-ID: <362081.c2541740578@nixpkgs.nixlore.dev>
In-Reply-To: <362081@nixpkgs.nixlore.dev>
References: <362081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362081#issuecomment-2541740578
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems only Apple's `Virtualization.framework` supports virtiofs.
