From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: bootstrap from CLISP on supported systems
Date: Thu, 26 Oct 2023 20:30:52 +0000
Message-ID: <263065.c1781853868@nixpkgs.nixlore.dev>
In-Reply-To: <263065@nixpkgs.nixlore.dev>
References: <263065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263065#issuecomment-1781853868
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind I can't read. x86_64-darwin segfaults here too. I'm trying ECL instead see if that works... otherwise I'll just restore binary bootstrap for x86_64-darwin. It's only a matter of time before that's an obsolete platform, anyway.
