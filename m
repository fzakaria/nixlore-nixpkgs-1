From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Mon, 06 Jan 2025 21:06:14 +0000
Message-ID: <368048.c2573927146@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#issuecomment-2573927146
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lucasew, is it possible to write the update script in a language other than bash, or will it add too much complexity? I don't think that this update script can be accomplished using a limited language like bash.

Custom update scripts are kinda tricky to make. BTW nix-update is made with python AFAIK.
