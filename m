From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Tue, 23 Sep 2025 04:19:42 +0000
Message-ID: <414558.c3322358464@nixpkgs.nixlore.dev>
In-Reply-To: <414558@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#issuecomment-3322358464
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we do all testing in separate derivations? I rather not depend on GCC at build time.

To make the others, I think it would be better to have `wild` and `wild-unwrapped`, but yes that does look weird with packages by name.
