From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Sat, 24 Aug 2024 06:51:46 +0000
Message-ID: <323355.c2308156316@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2308156316
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without `wrapGAppsHook`, I get `No GSettings schemas are installed on the system` at startup.

Thanks for testing. I switched from gtk to qt hook because I assumed the app was being rewritten in qt, due to a comment above. If the qt/opengl stuff works with the gtk hook alone then great! (Otherwise we can use both hooks too, but avoid double wrapping.)
