From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanidm: add support for multiple versions
Date: Thu, 21 Nov 2024 01:39:02 +0000
Message-ID: <357734.c2489888452@nixpkgs.nixlore.dev>
In-Reply-To: <357734@nixpkgs.nixlore.dev>
References: <357734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357734#issuecomment-2489888452
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won’t meet the `by-name` rules. I suggest taking a look at `openjfx`, `ninja`, and `apple-sdk` for some examples of how you can make multi‐version packages work while keeping `nixpkgs-vet` happy.
