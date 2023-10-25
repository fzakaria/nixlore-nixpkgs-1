From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bazel_6: 6.3.2 -> 6.4.0
Date: Wed, 25 Oct 2023 06:39:50 +0000
Message-ID: <262238.c1778610117@nixpkgs.nixlore.dev>
In-Reply-To: <262238@nixpkgs.nixlore.dev>
References: <262238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262238#issuecomment-1778610117
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the fetchAttrs hashes for linux amd64. I have modified hashes for other systems to fake hashes in order to let ofborg build them for me.

Unfortunately, all ofborg builds are failing, but I cannot really see why.

Could somebody provide hashes for envoy and jaxlib for linux aarch64 please?
