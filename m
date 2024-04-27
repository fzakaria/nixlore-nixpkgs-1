From: "wr7" <wr7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glsl_analyzer: init at 1.4.5
Date: Sat, 27 Apr 2024 12:40:20 +0000
Message-ID: <295076.c2080563272@nixpkgs.nixlore.dev>
In-Reply-To: <295076@nixpkgs.nixlore.dev>
References: <295076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295076#issuecomment-2080563272
X-GitHub-Login: wr7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> leaveDotGit is potentially not deterministic so we'd better avoid it

Good to know. I've just applied your suggestion, and `glsl_analyzer --version` still works.

Thanks
