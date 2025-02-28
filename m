From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Fri, 28 Feb 2025 19:51:27 +0000
Message-ID: <367695.c2691434488@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2691434488
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JFYI, I've just built my system from your latest commit (without rocmSupport = true, that takes ages, just rocm itself and ollama). Finally it works and I can schedule models across several GPUs without resorting to Docker. Thank you.

Zluda support would be very nice to have, it makes many things much easier.

If you are open to donations I would be happy to chip in.
