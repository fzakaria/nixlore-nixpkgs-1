From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl538Packages.CSSDOM: fix build
Date: Sat, 18 Nov 2023 10:17:46 +0000
Message-ID: <266921.c1817468086@nixpkgs.nixlore.dev>
In-Reply-To: <266921@nixpkgs.nixlore.dev>
References: <266921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266921#issuecomment-1817468086
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your commit fixes this already at the expense of removing a test. Mine uses an upstream patch and keeps the test. The question is do we care for having the test.
