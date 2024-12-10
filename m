From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Tue, 10 Dec 2024 17:38:41 +0000
Message-ID: <347222.c2532379603@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2532379603
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the topic of reducing closure size, the file `chrome/toolkit/content/global/buildconfig.html` inside `onmi.ja` contains paths to clang and rustc. Seems that's the only appearance. Can we get rid of it somehow?

Maybe, please mention a way I could do that, because I can only think is by doing a patch.
