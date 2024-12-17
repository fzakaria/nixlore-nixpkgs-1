From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: don't require network-online.target for multi-user.taget v2
Date: Tue, 17 Dec 2024 20:58:57 +0000
Message-ID: <365809.c2549616172@nixpkgs.nixlore.dev>
In-Reply-To: <365809@nixpkgs.nixlore.dev>
References: <365809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365809#issuecomment-2549616172
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run quite a few tests with complex networking setup and I couldn't find any issue. The warnings abut `After=network-online.target` without the `Wants=` have been there for a year, so they must have worked.

I added a release note for 25.05. Is there anything I have to do?
