From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: disable sandbox on x86_64-darwin
Date: Mon, 07 Oct 2024 21:26:47 +0000
Message-ID: <346933.c2397930004@nixpkgs.nixlore.dev>
In-Reply-To: <346933@nixpkgs.nixlore.dev>
References: <346933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346933#issuecomment-2397930004
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you’re happy with my approach, then I’d personally prefer it over this PR. I just didn’t want to rush a self‐merge, though it does already have an approval.

I don’t mind this PR as a stop‐gap, either, since it’s already doing the bad thing on `aarch64-darwin`. But I’d personally prefer to take the opportunity to do the right thing here.
