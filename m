From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: Add opencv 4.7.0 compatibility soname's
Date: Wed, 06 Mar 2024 10:08:31 +0000
Message-ID: <293126.r1919311439@nixpkgs.nixlore.dev>
In-Reply-To: <293126@nixpkgs.nixlore.dev>
References: <293126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293126#pullrequestreview-1919311439
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Today I've experienced the same "X Window" error using OpenCV 4.7 as well, so it seems not to be related to OpenCV 4.9. The overall situation definitely improves with this commit (as the package builds successfully), so fingers crossed that users will have a good experience :)

Reviewed-by: michaeladler <michaeladler@users.noreply.github.com>
