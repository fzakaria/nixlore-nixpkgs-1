From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Sat, 20 Jul 2024 22:23:11 +0000
Message-ID: <328272.c2241315941@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2241315941
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I don't think this is a good solution. Many members of the R community do not know python, and there's no technical reason not to continue to use R. Furthermore, this does not capture the logic of BIOC manager: BIOC releases are matched against specific R versions and it's important to use the correct release. Reimplementing details such as this in python would incur future maintenance burden. There are similar issues associated with reimplementing `availabe.packages()`.
