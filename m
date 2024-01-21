From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] killerbee: init at 3.0.0-beta.2
Date: Sun, 21 Jan 2024 14:17:20 +0000
Message-ID: <282429.c1902643431@nixpkgs.nixlore.dev>
In-Reply-To: <282429@nixpkgs.nixlore.dev>
References: <282429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282429#issuecomment-1902643431
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you should use the finalAttrs pattern here instead of the rec.

Let me share a couple of useful links regarding this:

History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293

Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes

Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
