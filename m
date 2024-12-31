From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.7.1 -> 0.8.1
Date: Tue, 31 Dec 2024 14:48:04 +0000
Message-ID: <369324.c2566508434@nixpkgs.nixlore.dev>
In-Reply-To: <369324@nixpkgs.nixlore.dev>
References: <369324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369324#issuecomment-2566508434
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is your nixpkgs-review result so much different to mine?

I was trying to debug that. It seems like a zfs eventual consistency issue. I added sync calls around the nixpkgs-review in my pipeline

I am queueing up nixpkgs-review to run overnight in my machine using ts
