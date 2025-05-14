From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caffe: fix compatibility with glog 0.7.x
Date: Wed, 14 May 2025 20:18:20 +0000
Message-ID: <404313.c2881457079@nixpkgs.nixlore.dev>
In-Reply-To: <404313@nixpkgs.nixlore.dev>
References: <404313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404313#issuecomment-2881457079
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm given that forcing a lower c++ std version causes abseil to complain, perhaps the only way to fix that would be to do as in #406280 and convert the use to a `std::shuffle` call.
