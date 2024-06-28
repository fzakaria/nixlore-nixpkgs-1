From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PAM Password quality] change password allowed using wrong credentials
Date: Fri, 28 Jun 2024 16:25:54 +0000
Message-ID: <287420.c2197270803@nixpkgs.nixlore.dev>
In-Reply-To: <287420@nixpkgs.nixlore.dev>
References: <287420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287420#issuecomment-2197270803
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot confirm this behaviour on NixOS 24.11. Upon entering a wrong password, followed by a new password and the confirmation of the new password you will receive a token manipulation error.
