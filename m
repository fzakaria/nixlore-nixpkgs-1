From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sun, 18 Aug 2024 00:36:57 +0000
Message-ID: <335110.c2295043568@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295043568
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, ofborg doesn’t like warnings. We have to fix in‐tree users first.

Re: Python packages, `pytestFlagsArray` seems much more common than `pytestFlags`. I don’t know why.
