From: "evverx" <evverx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix/avahi handle bogus services gracefully
Date: Sat, 23 Mar 2024 12:21:45 +0000
Message-ID: <298069.c2016477571@nixpkgs.nixlore.dev>
In-Reply-To: <298069@nixpkgs.nixlore.dev>
References: <298069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298069#issuecomment-2016477571
X-GitHub-Login: evverx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that an alternate option is to use the [0.9-rc1](https://github.com/avahi/avahi/releases/tag/v0.9-rc1) release candidate, but I don't know what the policy for using pre-releases

FWIW it's `rc` because it came with no release notes (the release notes are blocked by https://github.com/avahi/avahi/issues/516). Other than that it's a normal release with a lot of bug fixes and some distros like Arch have already switched to it.

There were some build system changes like https://github.com/avahi/avahi/commit/9350e8efce9955ea18ebf76dd5e8f18df1aea6ae and https://github.com/avahi/avahi/commit/bc116c05b15f1f478a40e47fe9fc68011cef1e50 that should probably affect the package though but I have to admit I'm not particularly familiar with NixOS packages so I'm not sure what should be changed. @jtojnar sorry to bother you could you take a look?
