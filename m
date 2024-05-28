From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Laravel: init at 5.8.1
Date: Tue, 28 May 2024 11:36:15 +0000
Message-ID: <314548.c2134999318@nixpkgs.nixlore.dev>
In-Reply-To: <314548@nixpkgs.nixlore.dev>
References: <314548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314548#issuecomment-2134999318
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that could be solved by wrapping the program. Tried it out by doing [yayayayaka@0e5be5f](https://github.com/yayayayaka/nixpkgs/commit/0e5be5f1ac41d3225cfab827c8840148c45bac86) and seems to work.

Not a bad idea. My first thought was that they install whatever composer version they want, but in the end it's just Laravel application installer, so I'll add the change. I also tested the code and seems to work just fine.
