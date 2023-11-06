From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: expose all modelsim programs
Date: Mon, 06 Nov 2023 22:09:07 +0000
Message-ID: <265921.c1796836088@nixpkgs.nixlore.dev>
In-Reply-To: <265921@nixpkgs.nixlore.dev>
References: <265921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265921#issuecomment-1796836088
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, it seems `vcover` is only partially packaged in the upstream installer :face_with_spiral_eyes: There's a wrapper script in bin/ that points to `../vco`, but vco fails to find the `vcover` program because it isn't there (anywhere).
