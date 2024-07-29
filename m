From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua: 0.11.1 -> 0.12.0-dev.4
Date: Mon, 29 Jul 2024 05:52:48 +0000
Message-ID: <327595.r2203985633@nixpkgs.nixlore.dev>
In-Reply-To: <327595@nixpkgs.nixlore.dev>
References: <327595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327595#pullrequestreview-2203985633
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure we wanna push prereleases into nixpkgs, if uiua had a "train release model" of nightly and beta, we could have separate packages for them, but making a dev package right now would just mean it would be out of date when the stable version was released and took precedence
