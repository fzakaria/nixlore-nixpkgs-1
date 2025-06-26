From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: drop
Date: Thu, 26 Jun 2025 00:13:32 +0000
Message-ID: <419916.c3006587057@nixpkgs.nixlore.dev>
In-Reply-To: <419916@nixpkgs.nixlore.dev>
References: <419916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419916#issuecomment-3006587057
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To the best of my understanding, Electron does in fact provide sandboxing mechanisms, which vieb is indeed using.

Electron, to our knowledge, does not provide isolation of the WebContentsView, which makes it only be suitable for trusted application code, but not for the public internet.

> When working with Electron, it is important to understand that Electron is not a web browser. It allows you to build feature-rich desktop applications with familiar web technologies, but your code wields much greater power. JavaScript can access the filesystem, user shell, and more. This allows you to build high quality native applications, but the inherent security risks scale with the additional powers granted to your code.

https://www.electronjs.org/docs/latest/tutorial/security/

> It's debatable whether that applies here

A browser is a browser is a browser. The rule applies, that's not debatable.
