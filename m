From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.recursivenodes: init at 0.3.0
Date: Sun, 04 May 2025 10:49:34 +0000
Message-ID: <403090.c2849140784@nixpkgs.nixlore.dev>
In-Reply-To: <403090@nixpkgs.nixlore.dev>
References: <403090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403090#issuecomment-2849140784
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient thanks for reviewing this pr and adding specific showcase for the package.

Still, I would prefer not adding the test case to the growing large nixpkgs repo. I think the pytestCheck hook is enough to valid the functionality of the package recursivenodes.
