From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.4.12.0 -> 10.0.0.0
Date: Thu, 10 Jul 2025 09:38:31 +0000
Message-ID: <399675.c3056587858@nixpkgs.nixlore.dev>
In-Reply-To: <399675@nixpkgs.nixlore.dev>
References: <399675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399675#issuecomment-3056587858
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably want to support both major versions;

Given that this is a leaf-package without any in-tree dependencies (at least according to the rebuild numbers), I'd say no, don't support multiple majors. User who want to stick with 9.x can stay on 25.05 for now - or should be able to override the package downstream with the old version without much complications.
