From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.llama-cpp-python: enable for Darwin
Date: Mon, 27 Jan 2025 01:10:42 +0000
Message-ID: <374698.c2614685669@nixpkgs.nixlore.dev>
In-Reply-To: <374698@nixpkgs.nixlore.dev>
References: <374698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374698#issuecomment-2614685669
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I figured out what the cause of the failure on the builder machine is. The fix is https://github.com/ggerganov/llama.cpp/pull/11441 ; I will backport it here later.
