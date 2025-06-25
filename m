From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lxml-html-clean: pin libxml2 to 2.13.8
Date: Wed, 25 Jun 2025 17:56:50 +0000
Message-ID: <419870.c3005670676@nixpkgs.nixlore.dev>
In-Reply-To: <419870@nixpkgs.nixlore.dev>
References: <419870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419870#issuecomment-3005670676
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaredmontoya I believe the culprit is `libxml2` though it may be that Fedora users do not face the problem because of the old version of it (see [the upstream discussion](https://github.com/fedora-python/lxml_html_clean/issues/24#issuecomment-2983689481))
