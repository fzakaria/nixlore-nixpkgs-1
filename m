From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Sat, 27 Jul 2024 03:15:42 +0000
Message-ID: <330066.c2253727066@nixpkgs.nixlore.dev>
In-Reply-To: <330066@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#issuecomment-2253727066
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

will an empty maintainer list `mantainers = with lib.mantainers; []` tigger a warning CI?
We might want to filter this one if it causes problem
