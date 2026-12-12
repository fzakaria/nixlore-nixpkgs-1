From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Sat, 12 Dec 2026 15:15:01 +0000
Message-ID: <473285.c7654053904@nixpkgs.nixlore.dev>
In-Reply-To: <473285@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#issuecomment-7654053904
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build succeeds without sandboxing, and I found a similar Gradle daemon connection issue in 89aec6e40d75e8d8734639e40840f3c7e66303e1.

I've applied the same sandbox workaround to Jelu and will rerun the sandboxed build to verify it. :)
