From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r2modman: update electron version
Date: Tue, 19 Dec 2023 20:48:39 +0000
Message-ID: <273455.c1863451644@nixpkgs.nixlore.dev>
In-Reply-To: <273455@nixpkgs.nixlore.dev>
References: <273455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273455#issuecomment-1863451644
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For sure, using `pname` as a shortcut is nice for DRY but creates a binding that goes too far.

I've switched to `finalAttrs` pattern in here: https://github.com/NixOS/nixpkgs/pull/275499 feel free to give a review
