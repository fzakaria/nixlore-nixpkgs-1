From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crackmapexec: Fails to run with python 3.12 due to missing imp module
Date: Mon, 12 Aug 2024 06:43:56 +0000
Message-ID: <333529.c2283215076@nixpkgs.nixlore.dev>
In-Reply-To: <333529@nixpkgs.nixlore.dev>
References: <333529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333529#issuecomment-2283215076
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if removal was the best choice for this tool but maybe netexec has all the features that crackmapexec had so it's alright.

As `netexec` is a fork, I guess that the feature set is comparable or even bigger in the meantime. `crackmapexec` is still available for 24.05 and could still be used after 24.11 with some magic.
