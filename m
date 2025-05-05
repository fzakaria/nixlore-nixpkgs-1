From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.7.0 -> 3.16.0
Date: Mon, 05 May 2025 21:51:50 +0000
Message-ID: <404480.r2816197878@nixpkgs.nixlore.dev>
In-Reply-To: <404480@nixpkgs.nixlore.dev>
References: <404480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404480#pullrequestreview-2816197878
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this! It looks fine to me, I just think we should run a quick manual smoke check to make sure that starting up a pod with this still works (e.g. with kata-qemu).

I can do that when I get a moment, or if you're able to that would be great.
