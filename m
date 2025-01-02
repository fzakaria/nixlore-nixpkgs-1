From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: elmPackages.elm-format
Date: Thu, 02 Jan 2025 08:38:45 +0000
Message-ID: <370084.c2567430510@nixpkgs.nixlore.dev>
In-Reply-To: <370084@nixpkgs.nixlore.dev>
References: <370084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370084#issuecomment-2567430510
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this. Unfortunetely Darwin build issues are a bit harder for me to debug but I will try look what this could be about. If there is anyone else willing to look into this please do.


EDIT: From the log it looks like GHC fails to build. So this one will be up to haskell packages folks to address.
