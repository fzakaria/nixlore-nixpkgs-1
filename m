From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Thu, 11 Jul 2024 09:07:03 +0000
Message-ID: <301634.c2222413328@nixpkgs.nixlore.dev>
In-Reply-To: <301634@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#issuecomment-2222413328
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you verify the test cases fail if they break? I find it hard to see whether it'll return a failure code if one of the tests in the middle fail.

Yeah they do, I used the test to validate my code. The `|| (echo "..." && false)` at the end of the assertions is what makes the script abort and the build fail when the assertion failed (the test script runs with `-e`).
