From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Thu, 21 Nov 2024 05:40:15 +0000
Message-ID: <357162.c2490124585@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#issuecomment-2490124585
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently working on adding tests so that we can prove that all of the setup hook works (mostly concerned with `findExternalAntLibs`, because nothing's using it yet).
