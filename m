From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.{fetchCargoVendor,importCargoLock}: support lockfile v4 escaping
Date: Wed, 08 Jan 2025 15:33:05 +0000
Message-ID: <371795.c2577969796@nixpkgs.nixlore.dev>
In-Reply-To: <371795@nixpkgs.nixlore.dev>
References: <371795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371795#issuecomment-2577969796
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know staging-next branch is used for fixing Hydra builds. While this fix isn't "so urgent" persay, as more and more packages adopt lockFile version 4, this could have become an issue when updating packages. So I wanted to get this within current staging-next cycle.

Checked the diff, most Rust packages are here just leafs, so I thought we shouldn't worry so much.
