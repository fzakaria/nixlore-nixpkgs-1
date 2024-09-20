From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 05:24:38 +0000
Message-ID: <341219.c2362851549@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362851549
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, those are breakpad dumps, not something you can immediately shove into gdb. Actually, here's another crazy idea: what if you `env -i steam`?
