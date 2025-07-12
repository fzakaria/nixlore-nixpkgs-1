From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Sat, 12 Jul 2025 21:38:14 +0000
Message-ID: <423933.c3066067155@nixpkgs.nixlore.dev>
In-Reply-To: <423933@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#issuecomment-3066067155
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can avoid contorting the output name by just unsetting `modules` and using `${outputs[modules]}`, I believe. Might require `__structuredAttrs` but would be as good a time as any to migrate to that if we're not already on it anyway.

Should be good now!
