From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Tue, 23 Jul 2024 02:27:36 +0000
Message-ID: <327114.c2244130978@nixpkgs.nixlore.dev>
In-Reply-To: <327114@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#issuecomment-2244130978
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging in the current form, mainly because of the parallel between `[ "static" "lib" "out" ]` and `_overrideFirst outputStatic "static" "$outputLib"`. We can always adjust/reconsider later

Thanks @emilazy
