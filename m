From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Enable profiler on more platforms
Date: Sun, 26 May 2024 11:55:53 +0000
Message-ID: <314832.c2132192482@nixpkgs.nixlore.dev>
In-Reply-To: <314832@nixpkgs.nixlore.dev>
References: <314832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314832#issuecomment-2132192482
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to assume this works on all platforms except ones where we have a reason to think it doesn't, like Redox?  On a platform it doesn't work on, it would be IMO less confusing to get an error about profiler_builtins not building than one about it being missing from the standard library.
