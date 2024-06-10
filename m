From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GJS programs need to be wrapped specially
Date: Mon, 10 Jun 2024 15:40:31 +0000
Message-ID: <318830.c2158694700@nixpkgs.nixlore.dev>
In-Reply-To: <318830@nixpkgs.nixlore.dev>
References: <318830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318830#issuecomment-2158694700
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make(Binary)Wrapper` takes 2 positional args, so that you can specify the wrapper name. Make the `basename`s match and that should address this issue.
