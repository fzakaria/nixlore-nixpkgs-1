From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfilemanager: move to by-name
Date: Mon, 21 Apr 2025 16:50:12 +0000
Message-ID: <400240.c2819004105@nixpkgs.nixlore.dev>
In-Reply-To: <400240@nixpkgs.nixlore.dev>
References: <400240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400240#issuecomment-2819004105
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds on all platforms in ofborg. Not sure why your darwin fails

it’s because nixpkgs-review-gha enables darwin sandboxing and one of dfilemanager’s deps doesn’t like darwin sandboxing.
