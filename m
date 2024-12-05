From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.4.1 -> 2.4.3
Date: Thu, 05 Dec 2024 16:19:08 +0000
Message-ID: <362117.r2482216994@nixpkgs.nixlore.dev>
In-Reply-To: <362117@nixpkgs.nixlore.dev>
References: <362117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362117#pullrequestreview-2482216994
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perfect timing! I've spent over a day trying to upgrade this package. I kept getting conflicts and hash mismatches. (I did `bundler lock && bundix` in vagrant and vagrant-libvirt source trees, but hit various build issues after that.)

Can you describe in the commit message exactly what you did?
