From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mesa: 24.3.4 -> 25.0.1
Date: Mon, 02 Jun 2025 09:49:56 +0000
Message-ID: <383432.c2929743856@nixpkgs.nixlore.dev>
In-Reply-To: <383432@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432#issuecomment-2929743856
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That package was broken long before this change, and osmesa is now gone upstream.

I'm using this package in my CI/CD pipeline. It should have been working before this change?!

Nevertheless, I'd suggest to mark it broken until it has been fixed.
I've filed an issue: https://github.com/horizon-eda/horizon/issues/809
