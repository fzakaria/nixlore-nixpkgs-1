From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The default java version in nixpkgs is EOL and insecure.
Date: Sun, 04 Feb 2024 19:45:46 +0000
Message-ID: <280901.c1925894322@nixpkgs.nixlore.dev>
In-Reply-To: <280901@nixpkgs.nixlore.dev>
References: <280901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280901#issuecomment-1925894322
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped the JFX versions in said PR. The versions for out of date JDK versions already fail to evaluate because those JDK versions are marked with known vulnerabilities.
