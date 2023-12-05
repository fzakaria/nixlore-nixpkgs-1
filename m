From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard issues since upgrading to 23.11
Date: Tue, 05 Dec 2023 09:15:47 +0000
Message-ID: <271866.c1840335469@nixpkgs.nixlore.dev>
In-Reply-To: <271866@nixpkgs.nixlore.dev>
References: <271866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271866#issuecomment-1840335469
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The options were moved in the previously mentioned PRs. Using the old options should throw a warning. However, I don't get a warning when using them on unstable (e92039b55bcd58469325ded85d4f58dd5a4eaf58). I've checked out the commit where this was introduced, and it doesn't throw a warning their either.

I'm not sure how I can debug this. Any ideas @l0b0 @rnhmjoj?
