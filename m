From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gimp-plugin-resynthesizer_2.0.3_=E2=86=92_g?= =?utf-8?q?imp-resynthesizer-scm?=
Date: Thu, 18 Apr 2024 10:27:09 +0000
Message-ID: <305017.c2063538827@nixpkgs.nixlore.dev>
In-Reply-To: <305017@nixpkgs.nixlore.dev>
References: <305017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305017#issuecomment-2063538827
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stable version of GIMP does not support Python 3 either. And the Python version has a work in progress branch targetting GIMP and Python 3:

https://github.com/bootchk/resynthesizer/tree/resynthesizer3

**Edit:** Nevermind, forgot we already disabled it in https://github.com/NixOS/nixpkgs/commit/d3b71d535cb65381881df40e9d71c00644ba957a
