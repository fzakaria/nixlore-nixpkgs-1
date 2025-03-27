From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.setuptools-scm: roll back tomli for < 3.11 support
Date: Thu, 27 Mar 2025 10:00:44 +0000
Message-ID: <393122.c2757453870@nixpkgs.nixlore.dev>
In-Reply-To: <393122@nixpkgs.nixlore.dev>
References: <393122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393122#issuecomment-2757453870
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we just push this with the fix of the missing patched tomli, and in an eventual update of setuptools-scm this should just somewhat automatically resolve should one of these two mentioned cases happen. I don't really have the free space to also take care of upstreaming right now.
