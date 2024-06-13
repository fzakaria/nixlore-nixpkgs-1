From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcl: refactor
Date: Thu, 13 Jun 2024 10:35:54 +0000
Message-ID: <317827.c2165270144@nixpkgs.nixlore.dev>
In-Reply-To: <317827@nixpkgs.nixlore.dev>
References: <317827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317827#issuecomment-2165270144
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I leave only `platforms.linux` because `kclvm` can't be compiled on `darwin` platforms, and I don't have `darwin` to check or debug why.
