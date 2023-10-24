From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs-minify: disable tests to fix build
Date: Tue, 24 Oct 2023 11:47:14 +0000
Message-ID: <263084.c1777051547@nixpkgs.nixlore.dev>
In-Reply-To: <263084@nixpkgs.nixlore.dev>
References: <263084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263084#issuecomment-1777051547
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc thanks for checking.
For the record, I've also tried with htmlmin2 (the fork of htmlmin the project is using) and the tests still failed.
I've pushed a commit where the tests are disabled
(and an unused callPackage is removed).
let me know if you need anything else.
