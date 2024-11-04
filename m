From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Mon, 04 Nov 2024 19:51:15 +0000
Message-ID: <342570.c2455573639@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-2455573639
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made https://github.com/NixOS/nixpkgs/pull/353697, which is a naive setup hook that copies maintainer-specified license files into the default output. A review of it would be appreciated.

I'll continue looking into making a fully automated `reuse-license-compliance-hook`.
