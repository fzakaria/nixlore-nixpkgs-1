From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] root: 6.30.06 -> 6.32.00
Date: Wed, 29 May 2024 23:07:13 +0000
Message-ID: <310309.c2138395339@nixpkgs.nixlore.dev>
In-Reply-To: <310309@nixpkgs.nixlore.dev>
References: <310309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310309#issuecomment-2138395339
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh okay, yes that makes sense. I'll look into it. Root requires C++ 17 or 20, and all libraries that are build with ROOT as a dependency need to be built with the same C++ standard for these dependents to work in the context of the ROOT C++ Interpreter, called Cling.
