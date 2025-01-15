From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typst: datetime.today() always return 1980-01-01
Date: Wed, 15 Jan 2025 20:49:54 +0000
Message-ID: <374125.c2593907796@nixpkgs.nixlore.dev>
In-Reply-To: <374125@nixpkgs.nixlore.dev>
References: <374125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374125#issuecomment-2593907796
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, if you want to opt into reproducibility for your Typst document, you must override the [`document.date`](https://typst.app/docs/reference/model/document/#parameters-date) field. So in this case, I agree that this is a bug. All because Nix is reproducible by default (I guess? at least for flakes) and Typst documents aren't (you need to opt in).
