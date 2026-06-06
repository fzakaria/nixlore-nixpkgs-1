From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roblox-studio: init at 0.681.0.6810806
Date: Sat, 06 Jun 2026 14:08:57 +0000
Message-ID: <424118.c4639114963@nixpkgs.nixlore.dev>
In-Reply-To: <424118@nixpkgs.nixlore.dev>
References: <424118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424118#issuecomment-4639114963
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean to say that existing versions change after newer versions are released? Because at the time I wrote this package originally, it was the latest version, and now it is not, yet the hash has not changed. I'm sorry if I'm not understanding correctly.

Yes and existing hashes change, so the main blocker for getting this pr out is not using `archive.org` to solve the hashes changing.
