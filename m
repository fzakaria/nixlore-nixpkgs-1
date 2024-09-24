From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Tue, 24 Sep 2024 07:36:58 +0000
Message-ID: <343919.c2370430264@nixpkgs.nixlore.dev>
In-Reply-To: <343919@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#issuecomment-2370430264
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good point, @Bot-wxt1221, I just assumed using `int` was acceptable. I can teston `aarch64-darwin` although I do not know how, could you provide some instructions with which we could asses whether things work as expected?
