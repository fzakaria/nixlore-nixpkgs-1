From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shdotenv: init at 0.14.0
Date: Sun, 13 Oct 2024 10:46:10 +0000
Message-ID: <348161.c2408926948@nixpkgs.nixlore.dev>
In-Reply-To: <348161@nixpkgs.nixlore.dev>
References: <348161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348161#issuecomment-2408926948
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zimward thank you very much for the review, the suggestions and the help 🙏. I don't use GPG but ssh for signing which I hadn't configured entirely 😅. It should be OK now I think.

Ah, so github actually uses the SSH key fingerprint too. I didn't know that, but the `fingerprint` attribute in the `maitainers` is only meant for GPG keys AFAIK. Your fixes commits should also be squashed into the appropriate commit to have a clean history.
