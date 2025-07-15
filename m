From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlagent: init at 1.25.0
Date: Tue, 15 Jul 2025 22:21:58 +0000
Message-ID: <424934.c3075926518@nixpkgs.nixlore.dev>
In-Reply-To: <424934@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934#issuecomment-3075926518
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So i fixed it again. I hopefully found an acceptable inbetween solution.

I am now using `escapeShellArgs` for the "well-defined" parts and add `escapeSystemdExecArgs` or all extra arguments.
