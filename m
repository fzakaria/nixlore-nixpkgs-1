From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darwin.Libsystem
Date: Fri, 16 Feb 2024 10:38:59 +0000
Message-ID: <288746.c1948138005@nixpkgs.nixlore.dev>
In-Reply-To: <288746@nixpkgs.nixlore.dev>
References: <288746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288746#issuecomment-1948138005
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the above workaround produces warnings of the following kind during linking:
```
ld: warning: object file (<blah>) was built for newer macOS version (13.0) than being linked (10.12)
```
