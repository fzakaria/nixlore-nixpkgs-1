From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Thu, 23 May 2024 05:08:07 +0000
Message-ID: <313774.r2072842134@nixpkgs.nixlore.dev>
In-Reply-To: <313774@nixpkgs.nixlore.dev>
References: <313774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313774#pullrequestreview-2072842134
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the patch out for a `substituteInPlace`, and wrapped the binary with `bc`. Also setup a simple `passthru.tests` so we have *something* to indicate if this breaks in the future, since we had to disable so many tests.

This is also fully ready for review now.
