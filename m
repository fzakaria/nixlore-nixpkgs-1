From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellarium: make qtwebengine an optional dependency
Date: Wed, 17 Sep 2025 12:18:59 +0000
Message-ID: <349497.c3302725797@nixpkgs.nixlore.dev>
In-Reply-To: <349497@nixpkgs.nixlore.dev>
References: <349497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349497#issuecomment-3302725797
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `qtwebengine` builds successfully on Darwin, this PR sets `withQtWebEngine = true` by default on all `qtwebengine`-supported platforms.
