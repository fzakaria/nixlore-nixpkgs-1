From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spyder: 5.5.6 -> 6.0.0
Date: Tue, 03 Sep 2024 07:25:10 +0000
Message-ID: <339189.c2325787286@nixpkgs.nixlore.dev>
In-Reply-To: <339189@nixpkgs.nixlore.dev>
References: <339189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339189#issuecomment-2325787286
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`orange3` is failing because of one of its other dependencies (`orange-canvas-core`) is broken.
Although this is unrelated, I submitted a fix in #339192
