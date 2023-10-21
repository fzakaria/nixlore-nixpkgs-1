From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Sat, 21 Oct 2023 15:52:59 +0000
Message-ID: <262401.c1773837752@nixpkgs.nixlore.dev>
In-Reply-To: <262401@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#issuecomment-1773837752
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Put the effort in to make it work with WolfSSL, which is the best option at the moment and seems to be the preferred path moving forward.
Should be less user-facing breakage than LibreSSL, actually!
