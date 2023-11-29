From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-public-api: 0.32.0 -> 0.33.1
Date: Wed, 29 Nov 2023 08:56:41 +0000
Message-ID: <270860.c1831478004@nixpkgs.nixlore.dev>
In-Reply-To: <270860@nixpkgs.nixlore.dev>
References: <270860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270860#issuecomment-1831478004
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether we want to backport such things... on one hand there's a bugfix in there, on the other it is not critical (from what I understand): https://github.com/Enselic/cargo-public-api/releases/tag/v0.33.0

Also, most users might import this from unstable anyways (or am I standing alone here?) :laughing:
