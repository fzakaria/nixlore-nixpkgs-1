From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 4.9.2 -> 4.9.4
Date: Thu, 09 May 2024 22:37:11 +0000
Message-ID: <310409.c2103555915@nixpkgs.nixlore.dev>
In-Reply-To: <310409@nixpkgs.nixlore.dev>
References: <310409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310409#issuecomment-2103555915
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best practice for packaging has changed since this was packaged, and it is now considered best to package by [name](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md). Refer to this commit for what the new best practices look like to quickemu. https://github.com/NixOS/nixpkgs/pull/310384
