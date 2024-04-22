From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: add utils output
Date: Mon, 22 Apr 2024 06:04:59 +0000
Message-ID: <304492.c2068557807@nixpkgs.nixlore.dev>
In-Reply-To: <304492@nixpkgs.nixlore.dev>
References: <304492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304492#issuecomment-2068557807
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can change from copying to moving those files, but how to make utils installed by default?
By using `meta.outputsToInstall = [ "out" "utils" ]` ?
