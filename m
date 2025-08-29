From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: patch out advertisement in --help message
Date: Fri, 29 Aug 2025 20:23:22 +0000
Message-ID: <400183.c3238183695@nixpkgs.nixlore.dev>
In-Reply-To: <400183@nixpkgs.nixlore.dev>
References: <400183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400183#issuecomment-3238183695
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this is unnecessary. It's not harmful to the user like tracking or auto-updates and this could slow down getting updates if Bitwarden ever changes the message.
