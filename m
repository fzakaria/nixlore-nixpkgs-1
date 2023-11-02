From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hipcc straight up broken
Date: Thu, 02 Nov 2023 22:26:03 +0000
Message-ID: <265095.c1791647765@nixpkgs.nixlore.dev>
In-Reply-To: <265095@nixpkgs.nixlore.dev>
References: <265095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265095#issuecomment-1791647765
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use ``rocmPackages_5.clr``.
The ``hipcc`` package itself doesn't include the wrapper.
