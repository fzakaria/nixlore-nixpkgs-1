From: "overby-me" <overby-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: (re-)export all `builtins` functions
Date: Fri, 23 Jan 2026 10:45:49 +0000
Message-ID: <369215.c3789625810@nixpkgs.nixlore.dev>
In-Reply-To: <369215@nixpkgs.nixlore.dev>
References: <369215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-3789625810
X-GitHub-Login: overby-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is disagreement around whether impure builtins should be exported, 
then I have created a new PR that exports pure builtins for now: https://github.com/NixOS/nixpkgs/pull/483020
