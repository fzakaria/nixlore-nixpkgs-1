From: "ndossche" <ndossche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-ctypes: cannot build (Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt])
Date: Mon, 14 Apr 2025 10:46:21 +0000
Message-ID: <398486.c2801295387@nixpkgs.nixlore.dev>
In-Reply-To: <398486@nixpkgs.nixlore.dev>
References: <398486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398486#issuecomment-2801295387
X-GitHub-Login: ndossche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand this. So that would mean the C locale on your system somehow considers "\xe4" as lowercase, which seems wrong to me. Is this something that maybe changed in more recent macOS versions?
What's the output of running the `locale` program in a terminal?
