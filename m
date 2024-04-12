From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-04-07
Date: Fri, 12 Apr 2024 06:44:01 +0000
Message-ID: <302489.c2051093663@nixpkgs.nixlore.dev>
In-Reply-To: <302489@nixpkgs.nixlore.dev>
References: <302489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302489#issuecomment-2051093663
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Undefined symbols for architecture x86_64:
>   "__os_trace_encode", referenced from:
>       __sanitizer::LogFullErrorReport(char const*) in sanitizer_mac.cpp.o
>   "__os_trace_internal", referenced from:
>       __sanitizer::LogFullErrorReport(char const*) in sanitizer_mac.cpp.
> ```

Interesting, could be an upstream issue?
