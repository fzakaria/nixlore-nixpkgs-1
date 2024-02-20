From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps fails if yarn lock has link lockentry
Date: Tue, 20 Feb 2024 15:08:57 +0000
Message-ID: <284157.c1954421238@nixpkgs.nixlore.dev>
In-Reply-To: <284157@nixpkgs.nixlore.dev>
References: <284157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284157#issuecomment-1954421238
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered the issue and fixed it using `substituteInPlace` in https://github.com/NixOS/nixpkgs/pull/290207
