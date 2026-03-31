From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable more tests in the vim/lua package set
Date: Tue, 31 Mar 2026 14:49:56 +0000
Message-ID: <267072.c4163234809@nixpkgs.nixlore.dev>
In-Reply-To: <267072@nixpkgs.nixlore.dev>
References: <267072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267072#issuecomment-4163234809
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that with bustedCheckHook, it should be "easy" (just need to set LUA_PATH) to run busted tests even with `buildVimPlugin`
