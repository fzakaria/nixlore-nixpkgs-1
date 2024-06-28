From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaxlib: fix bazel hash
Date: Fri, 28 Jun 2024 19:06:13 +0000
Message-ID: <321559.c2197477700@nixpkgs.nixlore.dev>
In-Reply-To: <321559@nixpkgs.nixlore.dev>
References: <321559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321559#issuecomment-2197477700
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting this PR won't fix it, since the hash you get now is a new one again. Something non-reproducible in the bazel build seems to change every few days
