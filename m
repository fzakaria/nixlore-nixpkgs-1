From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] linux_6_5: remove
Date: Wed, 28 Feb 2024 12:06:49 +0000
Message-ID: <292067.c1968844712@nixpkgs.nixlore.dev>
In-Reply-To: <292067@nixpkgs.nixlore.dev>
References: <292067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292067#issuecomment-1968844712
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll need to backport #291822 first, and that requires backporting https://github.com/NixOS/nixpkgs/pull/290768.
