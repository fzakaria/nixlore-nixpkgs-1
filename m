From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.setuptools-scm: roll back tomli for < 3.11 support
Date: Thu, 27 Mar 2025 10:19:59 +0000
Message-ID: <393122.c2757505265@nixpkgs.nixlore.dev>
In-Reply-To: <393122@nixpkgs.nixlore.dev>
References: <393122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393122#issuecomment-2757505265
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay. The postPatch solution above would automatically resolve itself when upstream removes the pin.

well, no, because it's replace-fail. (right?)

Though that method could break if the tomli package or its dependencies change again.
