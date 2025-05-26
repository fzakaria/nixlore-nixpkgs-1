From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] racket[-minimal]: 8.16 -> 8.17, move to pkgs/by-name, specify meta.sourceProvenance, remove redundant patch for Darwin
Date: Mon, 26 May 2025 04:34:17 +0000
Message-ID: <408242.c2908493282@nixpkgs.nixlore.dev>
In-Reply-To: <408242@nixpkgs.nixlore.dev>
References: <408242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408242#issuecomment-2908493282
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bodzioney It seems that this fails to build on aarch64-darwin due to "Reversed (or previously applied) patch detected". Do you know anything about it?
