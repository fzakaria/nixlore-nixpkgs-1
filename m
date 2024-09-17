From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: 1.29.2 -> 1.30.1
Date: Tue, 17 Sep 2024 22:41:02 +0000
Message-ID: <336900.c2357055595@nixpkgs.nixlore.dev>
In-Reply-To: <336900@nixpkgs.nixlore.dev>
References: <336900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336900#issuecomment-2357055595
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and runs as expected on x86_64-linux and there are no breaking changes in the release notes. We'll want to drop `kops_1_27` and make `kops_1_30` the default. Not sure why we still have `kops_1_26` so probably we'll wanna drop that one too.
