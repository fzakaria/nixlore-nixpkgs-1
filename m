From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/komga: add service hardening and misc format changes.
Date: Fri, 01 Mar 2024 11:00:33 +0000
Message-ID: <292477.r1910865295@nixpkgs.nixlore.dev>
In-Reply-To: <292477@nixpkgs.nixlore.dev>
References: <292477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292477#pullrequestreview-1910865295
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about the `SystemCallFilter` without digging a bit more and testing myself, but the rest of the hardening appears fine at first glance. One bit of feedback so far:
