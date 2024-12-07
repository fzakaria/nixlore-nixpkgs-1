From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Sat, 07 Dec 2024 12:36:11 +0000
Message-ID: <347776.c2525099792@nixpkgs.nixlore.dev>
In-Reply-To: <347776@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#issuecomment-2525099792
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Awesome! I'll get working on the issues, hopefully I can get around to it today or tomorrow.

You can simply workaround it the same way as i did for `userConfig`. Add an extra wrapper argument to launch your script, which checks an existance of your macro at correct path and place it there if one is missing.
