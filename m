From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Mon, 20 May 2024 14:50:32 +0000
Message-ID: <313144.c2120619389@nixpkgs.nixlore.dev>
In-Reply-To: <313144@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#issuecomment-2120619389
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably `throw` an actual error message (or possibly even simply `warn` for now) to explain why it would be removed
