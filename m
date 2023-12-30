From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunodo-cli: init at 0.10.3
Date: Sat, 30 Dec 2023 10:53:45 +0000
Message-ID: <275674.c1872504198@nixpkgs.nixlore.dev>
In-Reply-To: <275674@nixpkgs.nixlore.dev>
References: <275674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275674#issuecomment-1872504198
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildNpmPackage` would try to execute commands that require internet access to build the local dependencies. I cannot see how it would solve my problems. Am I missing something?
