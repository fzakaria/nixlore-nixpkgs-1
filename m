From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: turnon: crash on launch
Date: Thu, 20 Feb 2025 03:09:16 +0000
Message-ID: <383530.c2670355617@nixpkgs.nixlore.dev>
In-Reply-To: <383530@nixpkgs.nixlore.dev>
References: <383530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383530#issuecomment-2670355617
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an [upstream problem](https://github.com/swsnr/turnon/blame/61468f4de324f7ceed713b3a87549b5bc8567862/src/app.rs#L368) that was introduced in https://github.com/swsnr/turnon/commit/5e2dc0ee5dc3834bf8227caf087fa61e889261dd. Can you make an issue over there as well?
