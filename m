From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c-blosc2: init at 2.13.2, python3Packages.blosc2: 2.3.2 -> 2.5.1
Date: Fri, 09 Feb 2024 22:16:24 +0000
Message-ID: <287081.c1936676196@nixpkgs.nixlore.dev>
In-Reply-To: <287081@nixpkgs.nixlore.dev>
References: <287081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287081#issuecomment-1936676196
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm neither of those really feel appropriate here.

Have you considered the ghetto option of simply making the checker ignore any attrnames ending in a digit?
