From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lxml-html-clean: pin libxml2 to 2.13.8
Date: Thu, 26 Jun 2025 13:56:53 +0000
Message-ID: <419870.r2962234043@nixpkgs.nixlore.dev>
In-Reply-To: <419870@nixpkgs.nixlore.dev>
References: <419870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419870#pullrequestreview-2962234043
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This introduces a different `lxml` into `python-modules`, which will cause conflicts with the llxml version we already track, due to the transitive nature of python environments.

If lxml-html-clean is to be fixed, it is by patching its source code.

https://github.com/fedora-python/lxml_html_clean/issues/24
