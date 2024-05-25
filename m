From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flyctl: 0.2.52 -> 0.2.55
Date: Sat, 25 May 2024 00:24:46 +0000
Message-ID: <313157.c2130559728@nixpkgs.nixlore.dev>
In-Reply-To: <313157@nixpkgs.nixlore.dev>
References: <313157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313157#issuecomment-2130559728
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@billyb2 Looks like the issue was resolved in [flyctl#3561](https://github.com/superfly/flyctl/pull/3561) - my version bump to `0.2.58` in #314437 drops the test skip flag as it is no longer necessary.
