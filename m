From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensordict: 0.3.0 -> 0.3.1
Date: Thu, 29 Feb 2024 10:17:11 +0000
Message-ID: <291751.c1970822191@nixpkgs.nixlore.dev>
In-Reply-To: <291751@nixpkgs.nixlore.dev>
References: <291751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291751#issuecomment-1970822191
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update does not bring any regression.
`torchrl` is also broken on `master` as its dependency `pygame` is broken.
