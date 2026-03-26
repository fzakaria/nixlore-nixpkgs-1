From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.metaphlan: init at 4.1.0
Date: Thu, 26 Mar 2026 19:53:47 +0000
Message-ID: <311463.c4137806396@nixpkgs.nixlore.dev>
In-Reply-To: <311463@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463#issuecomment-4137806396
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs to be rebased to fix the conflict. I seemed to remember there being a python library you could import but I can't find any reference to it, so `buildPythonApplication` is indeed more appropriate. If you feel like opening up a superseding PR, go right ahead!
