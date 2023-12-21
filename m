From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-patchelf: add support for __structuredAttrs
Date: Thu, 21 Dec 2023 14:27:19 +0000
Message-ID: <272752.c1866363418@nixpkgs.nixlore.dev>
In-Reply-To: <272752@nixpkgs.nixlore.dev>
References: <272752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272752#issuecomment-1866363418
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil done in the last commit (update via force push). This test looks more solid :slightly_smiling_face: and indeed the test fails if I add the path with spaces when `__structureAttrs` is set to `false`.
