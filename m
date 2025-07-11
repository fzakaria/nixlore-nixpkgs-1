From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: 0.3.9 -> 0.3.12-metal
Date: Fri, 11 Jul 2025 02:00:12 +0000
Message-ID: <424163.c3059957733@nixpkgs.nixlore.dev>
In-Reply-To: <424163@nixpkgs.nixlore.dev>
References: <424163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424163#issuecomment-3059957733
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our update script needs an adjustment because upstream produces spurious tags for `-metal` and `-cu*`. Sent: https://github.com/NixOS/nixpkgs/pull/424204
