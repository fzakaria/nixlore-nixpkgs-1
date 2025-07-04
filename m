From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ungoogled-chromium: Freezes on startup
Date: Fri, 04 Jul 2025 02:46:56 +0000
Message-ID: <422005.c3034253236@nixpkgs.nixlore.dev>
In-Reply-To: <422005@nixpkgs.nixlore.dev>
References: <422005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422005#issuecomment-3034253236
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Code-Cleanser yup getting rid of my local config and cache directories for chromium fixed the crashing. I did not need to chmod /dev/shm.

I'm going to close this issue.
