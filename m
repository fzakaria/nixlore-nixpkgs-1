From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.75 -> 1.4.76
Date: Tue, 10 Sep 2024 20:41:00 +0000
Message-ID: <341096.c2341972423@nixpkgs.nixlore.dev>
In-Reply-To: <341096@nixpkgs.nixlore.dev>
References: <341096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341096#issuecomment-2341972423
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that due to [39df221](https://github.com/NixOS/nixpkgs/commit/39df221e77df89edb01151ad413c251bd8d52830)? Did it break a lot of VM tests?

Yes it did: https://github.com/NixOS/nixpkgs/pull/339535#issuecomment-2339405707. And it's already reverted.
