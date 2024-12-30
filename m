From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.IOPty: upgrade to 1.20
Date: Mon, 30 Dec 2024 09:55:15 +0000
Message-ID: <369330.c2565260201@nixpkgs.nixlore.dev>
In-Reply-To: <369330@nixpkgs.nixlore.dev>
References: <369330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369330#issuecomment-2565260201
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, just noticing that `IOTty` and `IOPty` points to the same tarball. Would you mind also updating this? `IOPty` should then be an alias to `IOTty` I think.
