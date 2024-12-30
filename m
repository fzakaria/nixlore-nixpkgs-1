From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.3.0 -> 18.4.0
Date: Mon, 30 Dec 2024 20:40:01 +0000
Message-ID: <368682.c2565897026@nixpkgs.nixlore.dev>
In-Reply-To: <368682@nixpkgs.nixlore.dev>
References: <368682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368682#issuecomment-2565897026
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes the cargo hash is different on different platform. It doesnt necessarily persist after dependency updates.
Ill try to build atuin on latest master and will make a PR if it fails with a hash mismatch
