From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vectorcode: 0.6.12 -> 0.7.4
Date: Sun, 29 Jun 2025 11:47:21 +0000
Message-ID: <420770.c3016624531@nixpkgs.nixlore.dev>
In-Reply-To: <420770@nixpkgs.nixlore.dev>
References: <420770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420770#issuecomment-3016624531
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I propose to mark `aarch64-linux` as broken. It's quite annoying to go around the onnxruntime issue.
> 
> Why this issue does not exist on x86_64/darwin? Why only aarch64-linux? This seems too specific and suspicious

No, we have known about this bug for a while now and it is indeed `aarch64-linux`-specific.
See [this](https://github.com/NixOS/nixpkgs/pull/417811#issue-3156561055) for context.
