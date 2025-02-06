From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Thu, 06 Feb 2025 19:24:04 +0000
Message-ID: <371569.c2640792914@nixpkgs.nixlore.dev>
In-Reply-To: <371569@nixpkgs.nixlore.dev>
References: <371569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371569#issuecomment-2640792914
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval, as `name` is mandatory for maintainers. I've added the name from your Github profile in https://github.com/NixOS/nixpkgs/pull/379894 to get the channels moving again - please submit a new PR if you'd prefer to go by something else.
