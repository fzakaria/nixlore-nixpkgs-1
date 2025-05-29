From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Thu, 29 May 2025 08:44:34 +0000
Message-ID: <409394.c2918733220@nixpkgs.nixlore.dev>
In-Reply-To: <409394@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#issuecomment-2918733220
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, what's the closure size difference between `jdk_headless`/`jre_headless` and a bespoke minimal JDK/JRE?

If it's not that high, it'll probably be lower maintenance to just swap the existing package to use `jdk_headless` as an input instead of maintaining a separate `sonar-scanner-cli-minimal` variant.
