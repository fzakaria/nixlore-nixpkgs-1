From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gaphor: 2.8.2 -> 2.26.0
Date: Thu, 15 Aug 2024 20:19:49 +0000
Message-ID: <316688.c2292161593@nixpkgs.nixlore.dev>
In-Reply-To: <316688@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688#issuecomment-2292161593
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

babel already has its own PR for staging in https://github.com/NixOS/nixpkgs/pull/334520. Would probably be better to wait on that

edit: you may also be able to [relax](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook) the dependency on babel
