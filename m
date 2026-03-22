From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/wrappers: pam may fail if one of the security wrappers has incorrect capabilities set
Date: Sun, 22 Mar 2026 21:20:28 +0000
Message-ID: <398934.c4107009430@nixpkgs.nixlore.dev>
In-Reply-To: <398934@nixpkgs.nixlore.dev>
References: <398934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398934#issuecomment-4107009430
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this and was very confused why login was totally broken. Opened PR to add build-time verification https://github.com/NixOS/nixpkgs/pull/502310
