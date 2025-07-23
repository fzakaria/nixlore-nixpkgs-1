From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff: don't propagate unnecessary build inputs
Date: Wed, 23 Jul 2025 16:16:40 +0000
Message-ID: <292568.c3109288737@nixpkgs.nixlore.dev>
In-Reply-To: <292568@nixpkgs.nixlore.dev>
References: <292568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292568#issuecomment-3109288737
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are likely other packages that have picked up this dependency from `libtiff` but I only found one in doing a statistical build of packages yesterday (`libappimage`).
