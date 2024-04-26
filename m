From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jreleaser-cli: init at 1.13.1
Date: Fri, 26 Apr 2024 12:38:49 +0000
Message-ID: <301914.c2079307395@nixpkgs.nixlore.dev>
In-Reply-To: <301914@nixpkgs.nixlore.dev>
References: <301914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301914#issuecomment-2079307395
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought of that @CyberShadow but then the `Revision: ` column in the `--version` output would reference a commit hash that does not exist upstream. That sounds _bad_ to me.

I agree. But, in my humble opinion, the better thing to do here is to simply patch out printing that line from the output (or replace it with a note that it is a `nixpkgs` build), rather than falling back to packaging the upstream binary.
