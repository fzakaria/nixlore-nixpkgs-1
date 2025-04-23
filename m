From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Wed, 23 Apr 2025 08:43:35 +0000
Message-ID: <383528.r2786453652@nixpkgs.nixlore.dev>
In-Reply-To: <383528@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#pullrequestreview-2786453652
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This might be one of these cases where one day someone will try to use this with intermediates, it doesn’t work and then they are in the famous "how could this ever have worked" situation. Well, they will need to figure it out then. Besides the intermediate stuff this looks sane and we shouldn’t keep js users keep pointing to bespoke branches.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
