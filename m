From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheKafka: init 3.8.0
Date: Mon, 26 Aug 2024 06:58:42 +0000
Message-ID: <334901.c2309475862@nixpkgs.nixlore.dev>
In-Reply-To: <334901@nixpkgs.nixlore.dev>
References: <334901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334901#issuecomment-2309475862
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like merge commit clashed with a test addition and broke `.tests` eval. Proposed the fix a:
- https://github.com/NixOS/nixpkgs/pull/337406
