From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: 2.16 -> 3.0.0
Date: Thu, 19 Dec 2024 14:00:04 +0000
Message-ID: <366136.r2514815950@nixpkgs.nixlore.dev>
In-Reply-To: <366136@nixpkgs.nixlore.dev>
References: <366136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366136#pullrequestreview-2514815950
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit torn regarding bird2. It's going to receive coninued maintenance and if we would want to merge this now i would say we definitely should keep it arround but i guess we'll see how the situation is when 3.0.1 (or hoewer it will be called) is released.

If we change the "bird" package to v3 i would suspect this warrants a changelog entry? But not too familiar with procedures.

In expectation of the eventual merge I've created created in the meantime #366190 to get rid of `bird2` specifics. If there are opinions those would be appreciated over there.
