From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system `types.attrTag` shadows `name` argument for inner submodules
Date: Fri, 01 Nov 2024 11:15:07 +0000
Message-ID: <351888.c2451711470@nixpkgs.nixlore.dev>
In-Reply-To: <351888@nixpkgs.nixlore.dev>
References: <351888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351888#issuecomment-2451711470
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! I think the best way to resolve that would go in the direction of https://github.com/NixOS/nixpkgs/pull/97378#issuecomment-832355903, see also https://github.com/NixOS/nixpkgs/pull/344216
