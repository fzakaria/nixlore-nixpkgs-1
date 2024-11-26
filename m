From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IMAP error: unexpected EOF when syncing but not when listing
Date: Tue, 26 Nov 2024 05:00:41 +0000
Message-ID: <352446.c2499663173@nixpkgs.nixlore.dev>
In-Reply-To: <352446@nixpkgs.nixlore.dev>
References: <352446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352446#issuecomment-2499663173
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same error, any resolutions @sjoerdtimmer ?

EDIT: It seems like it's a network issue, you do it enough number of times, it'll finish or you can have the command run in loop till exit code 0 aswell. my current workaround.
