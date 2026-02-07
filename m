From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loupe: argument list too long (error 7)
Date: Sat, 07 Feb 2026 12:07:36 +0000
Message-ID: <319321.c3864381441@nixpkgs.nixlore.dev>
In-Reply-To: <319321@nixpkgs.nixlore.dev>
References: <319321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319321#issuecomment-3864381441
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info, @paperluigis, that is helpful. Could you please check the full set of arguments with `strace --follow-forks -v --string-limit=255 --trace=execve loupe path/to/image` to see if it is environment variables or arguments that are contributing to the error?
