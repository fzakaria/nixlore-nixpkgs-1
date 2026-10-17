From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `elapsed_sec` to `JunitXMLLogger`
Date: Sat, 17 Oct 2026 07:15:40 +0000
Message-ID: <354006.r5556795537@nixpkgs.nixlore.dev>
In-Reply-To: <354006@nixpkgs.nixlore.dev>
References: <354006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354006#pullrequestreview-5556795537
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.
Can you extend the junit test-case (see `nixos/tests/all-tests.nix`) to assert that this is being set properly, please?
