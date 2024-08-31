From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.5 -> 0.3.8
Date: Sat, 31 Aug 2024 19:55:17 +0000
Message-ID: <336964.c2323028955@nixpkgs.nixlore.dev>
In-Reply-To: <336964@nixpkgs.nixlore.dev>
References: <336964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336964#issuecomment-2323028955
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my attempts, it seems the unit test TestHomogeneousGPUs (in server/sched_test.go) for the ollama-server is failing somehow since 0.3.6 though nothing appears to have changed for the test. The only odd thing I see is the `return` (https://github.com/ollama/ollama/blob/4c4fe3f87fe1858b35bd0d41e093a0039ec4cee4/server/sched_test.go#L689) doesn't have a `nil` but again that's been like that for a while.
