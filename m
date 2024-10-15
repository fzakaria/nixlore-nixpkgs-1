From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Tue, 15 Oct 2024 07:40:07 +0000
Message-ID: <348479.c2413125852@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#issuecomment-2413125852
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also tried removing the `CGO_ENABLED = 0;` line to see if it made any difference but I've got the same result.
