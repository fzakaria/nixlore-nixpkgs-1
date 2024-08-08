From: "robertosw" <robertosw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.opentelemetry-instrumentation-asgi
Date: Thu, 08 Aug 2024 21:17:48 +0000
Message-ID: <331056.c2276666539@nixpkgs.nixlore.dev>
In-Reply-To: <331056@nixpkgs.nixlore.dev>
References: <331056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331056#issuecomment-2276666539
X-GitHub-Login: robertosw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to link these two issues:  An issue in the source repo has been created a few days ago: https://github.com/open-telemetry/opentelemetry-python-contrib/issues/2776

For anyone wondering (like me :D) tests for this pythonPackage have already been disabled in nixpkgs-master: https://github.com/NixOS/nixpkgs/commit/b7ac9d147b09455ca948ef8eba72c872932f55f1
