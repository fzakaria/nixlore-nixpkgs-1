From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Correct CC/CXX variables are clobbered for almost-static Rust package builds on Darwin
Date: Mon, 25 Nov 2024 12:34:58 +0000
Message-ID: <356783.c2497902912@nixpkgs.nixlore.dev>
In-Reply-To: <356783@nixpkgs.nixlore.dev>
References: <356783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356783#issuecomment-2497902912
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter the same issue. The issue occurs only when build = host. Switching order to build > host > target would be enough?
