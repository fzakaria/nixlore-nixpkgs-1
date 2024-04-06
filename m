From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jreleaser-cli: init at 1.13.1
Date: Sat, 06 Apr 2024 20:32:10 +0000
Message-ID: <301914.c2041192012@nixpkgs.nixlore.dev>
In-Reply-To: <301914@nixpkgs.nixlore.dev>
References: <301914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301914#issuecomment-2041192012
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CyberShadow It is possible, but as it downloads about every single JDK vendor you can think of and more during its build, I would rather avoid that. It overflows my /tmp dir and I have ~32 GiB of RAM in total… The author also said it needs some slightly peculiar versions of gradle, if I can get away with packaging their artifact (Released on GitHub, including all kinds of attestation) I would prefer that. Figuring out how exactly to bastardize their build to be nicer on resources does not sound like the best idea to me.

If it is a blocker I could spend some time, I am just not convinced it is a good idea.
