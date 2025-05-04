From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sun, 04 May 2025 01:19:14 +0000
Message-ID: <403889.r2813330908@nixpkgs.nixlore.dev>
In-Reply-To: <403889@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#pullrequestreview-2813330908
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the issue with `versionCheckHook`, could you run with more debug as the error suggests?

I suspect that this happens because this check assumes the executable is hermetic. Maybe the program needs the `HOME` variable to be set or something. In such a case, we can use another tester.
