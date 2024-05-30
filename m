From: "danobi" <danobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblldb.so.18.1 shared library dependencies not correctly set
Date: Thu, 30 May 2024 22:52:05 +0000
Message-ID: <315214.c2140971537@nixpkgs.nixlore.dev>
In-Reply-To: <315214@nixpkgs.nixlore.dev>
References: <315214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315214#issuecomment-2140971537
X-GitHub-Login: danobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy , perhaps your host system has the correct version of the dependency installed? 

I found the string in cmake source: https://github.com/Kitware/CMake/blob/124e50abbd335f3a6b70846ee2a50dc66015a951/Source/cmFileCommand.cxx#L1060

Trying to find lldb cmake sources now
