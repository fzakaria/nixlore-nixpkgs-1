From: "cch000" <cch000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Mon, 23 Sep 2024 11:21:41 +0000
Message-ID: <342082.c2367924081@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2367924081
X-GitHub-Login: cch000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also getting this message, but in my case it does not add a delay. My setup is a btrfs partition and no swap partition. Is this an issue with lvm2?
