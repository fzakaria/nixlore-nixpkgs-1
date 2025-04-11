From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost188: init at 1.88.0
Date: Fri, 11 Apr 2025 18:38:59 +0000
Message-ID: <397759.c2797753377@nixpkgs.nixlore.dev>
In-Reply-To: <397759@nixpkgs.nixlore.dev>
References: <397759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397759#issuecomment-2797753377
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are your thoughts on the addition of `versionBetween`?

I am indifferent. However there is line 221 that could benefit from the same change. But we might as well not introduce it to keep the change minimal.

> Happy to rebase onto `master` once the build passes and the number of rebuilds has decreased :)

It has decreased, so you can :)
