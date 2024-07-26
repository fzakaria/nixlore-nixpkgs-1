From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: move __attrsFailEvaluation to allow deeper inspection
Date: Fri, 26 Jul 2024 15:59:39 +0000
Message-ID: <324682.c2253054858@nixpkgs.nixlore.dev>
In-Reply-To: <324682@nixpkgs.nixlore.dev>
References: <324682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324682#issuecomment-2253054858
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally removed `recurseIntoAttrs` for Python 3.11 and 3.12. @mweinelt fixed it in #330205.
