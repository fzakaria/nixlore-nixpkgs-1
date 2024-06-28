From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Fri, 28 Jun 2024 21:01:52 +0000
Message-ID: <288931.c2197655385@nixpkgs.nixlore.dev>
In-Reply-To: <288931@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#issuecomment-2197655385
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RFC has chosen `nixfmt-rfc-style`.
Avoid `alejandra` or `nixfmt-classic` (deprecated).

`nixfmt-rfc-style` is available from `24.05` or `unstable`. `23.11` is missing it.

Use it manually and check. I think the difference will be clear. Particularly on parameters:

![image](https://github.com/NixOS/nixpkgs/assets/5861043/d633e1f8-6aa9-46d4-a1e1-61d1d4a6f1e8)
