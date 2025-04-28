From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Mon, 28 Apr 2025 13:40:06 +0000
Message-ID: <402297.c2835284108@nixpkgs.nixlore.dev>
In-Reply-To: <402297@nixpkgs.nixlore.dev>
References: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-2835284108
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FHS wrap the builder in my Android sandboxes

If we are talking about FHS wrapping android studio, it will make it harder to use the integrated terminal. For example, sudo won't work inside the container.
