From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-native: init at 22.1.0.5
Date: Thu, 05 Dec 2024 09:25:25 +0000
Message-ID: <362014.r2481041394@nixpkgs.nixlore.dev>
In-Reply-To: <362014@nixpkgs.nixlore.dev>
References: <362014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362014#pullrequestreview-2481041394
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Still this problem. https://github.com/NixOS/nixpkgs/pull/348084#issuecomment-2445804206

> > @Aleksanaa are there any other problems? Thanks for the help btw!

> Sorry, I missed this thread because I was busy. I think the main problem is that we don't know how other projects will use wgpu-native, so we don't know how to prepare headers for them. If our method is wrong, it may have the opposite effect. Generally, libraries in Nixpkgs have some programs depending on it, so we know we packaged it correctly. 

I'd like to see at least one consumer of it, so we can ensure that we do things in the expected way.
