From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.27.8 -> 3.27.9
Date: Thu, 14 Dec 2023 20:07:36 +0000
Message-ID: <271629.c1856510113@nixpkgs.nixlore.dev>
In-Reply-To: <271629@nixpkgs.nixlore.dev>
References: <271629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271629#issuecomment-1856510113
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that it's a darwin framework newly added as a build dependency in `libkrb5`. Worth checking if you r `staging` checkout already has https://github.com/NixOS/nixpkgs/pull/271846 fix.
