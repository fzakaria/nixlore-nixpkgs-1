From: "PhoqueEberlue" <PhoqueEberlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Tue, 11 Mar 2025 15:28:31 +0000
Message-ID: <384975.c2714766034@nixpkgs.nixlore.dev>
In-Reply-To: <384975@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#issuecomment-2714766034
X-GitHub-Login: PhoqueEberlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that using `propagatedBuildInputs` and `propagatedNativeBuildInputs` is a bad practice?
So I removed them just in case.
