From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Mon, 04 Dec 2023 20:33:20 +0000
Message-ID: <269356.c1839430760@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1839430760
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://en.wikipedia.org/wiki/Continuous_testing is indeed a thing

It always has been :smile:

> For clarity we should probably stick to

Alright, fixing the acronym can wait until another day.  I've pushed 1f8232eb1e35b64ec2562cae2c147164e74652d0 which changes `<nixpkgs/ct>` to `<nixpkgs/tests>`.
