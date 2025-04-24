From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix tests in darwin sandbox
Date: Thu, 24 Apr 2025 09:33:25 +0000
Message-ID: <401214.c2826974283@nixpkgs.nixlore.dev>
In-Reply-To: <401214@nixpkgs.nixlore.dev>
References: <401214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401214#issuecomment-2826974283
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be `lib.optionalString stdenv.isDarwin` ?
