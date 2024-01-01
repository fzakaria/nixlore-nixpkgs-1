From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: drbd-utils
Date: Mon, 01 Jan 2024 23:12:19 +0000
Message-ID: <277921.c1873518914@nixpkgs.nixlore.dev>
In-Reply-To: <277921@nixpkgs.nixlore.dev>
References: <277921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277921#issuecomment-1873518914
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you used the `master` branch or `23.11` to test that? Which bash version was used for the build?

> I am not sure renaming the package isn't going to break anyone's usecase. 🤷

True that is a risk. I have only found the `ocf-resource-agents` package using drbd and i have updated it, but i would still break the configs of the users. Let's see if i can find a better way to have utils and optionally the driver.
