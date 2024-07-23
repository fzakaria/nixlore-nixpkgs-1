From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ranger: Can't `. ranger` to keep current directory
Date: Tue, 23 Jul 2024 14:58:22 +0000
Message-ID: <265438.c2245490343@nixpkgs.nixlore.dev>
In-Reply-To: <265438@nixpkgs.nixlore.dev>
References: <265438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265438#issuecomment-2245490343
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a few lines of code in a couple shell languages here: https://yazi-rs.github.io/docs/quick-start#shell-wrapper
Those will create a function that opens yazi (a ranger clone) and when you close yazi, you'll "be returned to shell, in the directory browsed to in step 2."  (quote from the first comment in this issue)
