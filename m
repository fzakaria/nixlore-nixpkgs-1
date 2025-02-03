From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: fix btrfs images
Date: Mon, 03 Feb 2025 00:01:07 +0000
Message-ID: <378579.c2629633548@nixpkgs.nixlore.dev>
In-Reply-To: <378579@nixpkgs.nixlore.dev>
References: <378579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378579#issuecomment-2629633548
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working btrfs images are a priority over binfmt support. Why don't you want to use binfmt over cross compilation? I would always try to avoid binfmt if possible and I've not come across a good reason to why you'd want to use it to build images.
