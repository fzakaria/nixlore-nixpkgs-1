From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rJava: set JAVA_HOME, fixes darwin
Date: Thu, 14 Nov 2024 20:30:39 +0000
Message-ID: <355931.c2477352531@nixpkgs.nixlore.dev>
In-Reply-To: <355931@nixpkgs.nixlore.dev>
References: <355931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355931#issuecomment-2477352531
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised it even worked with the env-var only being set at build time.
(I haven't looked at the code, maybe its expected to work like that)
