From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile,doc/build-helpers: assert destination without a leading slash
Date: Sun, 22 Sep 2024 17:59:43 +0000
Message-ID: <343595.c2366896017@nixpkgs.nixlore.dev>
In-Reply-To: <343595@nixpkgs.nixlore.dev>
References: <343595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343595#issuecomment-2366896017
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the error message as per https://github.com/NixOS/nixpkgs/pull/343595#discussion_r1770306919 which also now includes the offending input printed back.

I've also updated the check expression to use the logical implication operator as per https://github.com/NixOS/nixpkgs/pull/343595#discussion_r1769678070
