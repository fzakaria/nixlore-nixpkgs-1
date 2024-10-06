From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discuss how many versions of Kernel flavors to keep
Date: Sun, 06 Oct 2024 18:57:26 +0000
Message-ID: <346018.c2395544257@nixpkgs.nixlore.dev>
In-Reply-To: <346018@nixpkgs.nixlore.dev>
References: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018#issuecomment-2395544257
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if we have a programmatic way of telling which kernel is the latest LTS. It would be easy to adapt the script to only maintain the latest LTS kernel that has patches and the latest stable kernel that has patches if we have a reliable source of that data it can read from.

Sorry for the neglect the hardened kernels and profile have seen. I am still interested in making them a good option at some point, but other things have taken priority, and I don’t want them to cause a burden on the kernel maintainers. I am okay with whatever kernel maintainers want to reduce the hassle here. If there’s a concrete task with the update script that needs doing I can look into doing it. I wouldn’t object strongly to just dropping the hardened kernels entirely either if they are causing too many problems, although it would be nice in that case if the door was open to them returning at a later date if I or someone else can actually properly take responsibility for them.
