From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: gate `elfutils` on `lib.meta.availableOn stdenv.hostPlatform elfutils`
Date: Wed, 27 Mar 2024 14:42:59 +0000
Message-ID: <299250.c2022951179@nixpkgs.nixlore.dev>
In-Reply-To: <299250@nixpkgs.nixlore.dev>
References: <299250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299250#issuecomment-2022951179
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea what the source of the rebuilds is?

I didn't initially, but I think I do now: it's the order of the libraries being different in the buildInputs list. The list is ordered, and this jiggles it!
