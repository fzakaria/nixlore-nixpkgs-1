From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ttop
Date: Wed, 09 Oct 2024 15:13:40 +0000
Message-ID: <347429.c2402622921@nixpkgs.nixlore.dev>
In-Reply-To: <347429@nixpkgs.nixlore.dev>
References: <347429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347429#issuecomment-2402622921
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ttop` is very out of date in `nixpkgs`. 
tried updating it to `1.5.2` but it fails to compile due to the `parsetoml` dependency
