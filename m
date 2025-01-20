From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: remove 28, update apps
Date: Mon, 20 Jan 2025 05:34:02 +0000
Message-ID: <374902.c2601408622@nixpkgs.nixlore.dev>
In-Reply-To: <374902@nixpkgs.nixlore.dev>
References: <374902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374902#issuecomment-2601408622
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was this merged without running the NixOS tests? They fail with
```
push server (version 0.7.0) is not the same version as the app (version 1.0.0).
```
