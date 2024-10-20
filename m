From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 20 Oct 2024 20:05:51 +0000
Message-ID: <350069.c2425198366@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2425198366
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, there's a build issue that literally just popped up even there were no changes upstream: [WiVRn/WiVRn#154](https://github.com/WiVRn/WiVRn/issues/154)
> 
> I am currently using v0.20 on my desktop and it works fine, so I believe some package change in nixpkgs results in this error.

Looks like it is related to: https://github.com/WiVRn/WiVRn/commit/be95ec84b56794ca8d97bb8b21dec6443ba57bc4
