From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openai-whisper-cpp: performance regression after upgrade to 24.11
Date: Sat, 14 Dec 2024 11:38:20 +0000
Message-ID: <357736.c2543069609@nixpkgs.nixlore.dev>
In-Reply-To: <357736@nixpkgs.nixlore.dev>
References: <357736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357736#issuecomment-2543069609
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PapayaJackal  This was caused by the dynamic backend selection not working correctly.
