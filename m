From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.ansible
Date: Sun, 29 Jun 2025 18:41:05 +0000
Message-ID: <390977.c3016968155@nixpkgs.nixlore.dev>
In-Reply-To: <390977@nixpkgs.nixlore.dev>
References: <390977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390977#issuecomment-3016968155
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ansible 2.18 (with Python 3.13 support) has been merged with https://github.com/NixOS/nixpkgs/pull/411654 and now the issue _should_ be fine. At least not reproducible on the current `master` as the dependency on `future` has been removed with the merge of https://github.com/NixOS/nixpkgs/pull/418968 in the meantime.

If the issue still persists (hopefully not 🤞) or another one pops up, give us a heads-up and we will have a look 🕵
