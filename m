From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Fri, 28 Mar 2025 17:15:31 +0000
Message-ID: <392817.c2761965820@nixpkgs.nixlore.dev>
In-Reply-To: <392817@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#issuecomment-2761965820
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but looks like I forgot to tell you to add `nixosTests.bitbox-bridge` to the package's passthru.tests.

I'll do it myself and then merge.
