From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openwebrxplus: init at 1.2.70
Date: Wed, 09 Oct 2024 22:37:59 +0000
Message-ID: <347566.c2403545782@nixpkgs.nixlore.dev>
In-Reply-To: <347566@nixpkgs.nixlore.dev>
References: <347566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347566#issuecomment-2403545782
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if we should keep the packages local to openwebrx.

No, it's probably a direct hindrance for debugging if you do so. At least, that's what I found in the original efforts to make the package work; I had @arcnmx help me fix it up in the end as a result.
