From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itgmania: 1.0.0 -> 1.0.1
Date: Wed, 26 Mar 2025 16:47:25 +0000
Message-ID: <393276.c2755077035@nixpkgs.nixlore.dev>
In-Reply-To: <393276@nixpkgs.nixlore.dev>
References: <393276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393276#issuecomment-2755077035
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ITGmania 1.0.1 has not yet had a final release, this version will likely be overwritten. If that happens, this will fail to build as the tag will point to a different commit.

The final release is expected to occur within a few hours. I'll check at that point whether the hash matches what's in this PR, and if not I can manually create a new 1.0.1 update PR.
