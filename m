From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: add rocm support
Date: Sat, 27 Apr 2024 16:37:28 +0000
Message-ID: <286723.c2081042283@nixpkgs.nixlore.dev>
In-Reply-To: <286723@nixpkgs.nixlore.dev>
References: <286723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286723#issuecomment-2081042283
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an error for this:
`rocBLAS error: Could not initialize Tensile host: No devices found`
and then the program segfault.
