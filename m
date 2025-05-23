From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: cs50 (python package)
Date: Fri, 23 May 2025 17:38:02 +0000
Message-ID: <410233.c2905276252@nixpkgs.nixlore.dev>
In-Reply-To: <410233@nixpkgs.nixlore.dev>
References: <410233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410233#issuecomment-2905276252
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi!  wow, that was very fast.  thanks a lot for it.

unfortunately my system just died.

but checking from the pr diff part, it seems to be extremely similar to what i did in above comment, so i think it should work.

in above shared package, it errored out at `pythonImportsCheck = [ "cs50.get_int" ];`

and i didn't get time to check with `doCheck = true;` as the upstream does contain some tests.
