From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 30 Dec 2024 19:49:01 +0000
Message-ID: <367695.c2565858847@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2565858847
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently working on diagnosing what looks like a heap corruption issue occurring when running pytorch 2.6 on top of this PR. Found multiple UB issues in ROCR-Runtime, not clear if they're related.

https://github.com/ROCm/ROCR-Runtime/issues/271  
https://github.com/ROCm/ROCR-Runtime/issues/272
