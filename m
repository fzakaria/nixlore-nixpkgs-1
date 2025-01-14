From: "askielboe" <askielboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvenc: 1.12.1 -> 1.13.0
Date: Tue, 14 Jan 2025 23:30:54 +0000
Message-ID: <372214.c2591314681@nixpkgs.nixlore.dev>
In-Reply-To: <372214@nixpkgs.nixlore.dev>
References: <372214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372214#issuecomment-2591314681
X-GitHub-Login: askielboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.13.0 introduced some changes to the cmake build variables that broke the build on Darwin, see https://github.com/NixOS/nixpkgs/pull/373879 for a potential fix.
