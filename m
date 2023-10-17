From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernels-org.json: remove 6.4
Date: Tue, 17 Oct 2023 08:46:39 +0000
Message-ID: <261368.c1765957736@nixpkgs.nixlore.dev>
In-Reply-To: <261368@nixpkgs.nixlore.dev>
References: <261368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261368#issuecomment-1765957736
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, right, bcachefs.  We need to wait for https://github.com/NixOS/nixpkgs/pull/256638 so this has to go to staging.  It also means it's not backportable, but that's fine, because nobody should be running the update script on stable anyway.
