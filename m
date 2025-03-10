From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rstudioWrapper` Breaks On MacOS in `buildenv` unless it is alone
Date: Mon, 10 Mar 2025 22:26:35 +0000
Message-ID: <388770.c2711985420@nixpkgs.nixlore.dev>
In-Reply-To: <388770@nixpkgs.nixlore.dev>
References: <388770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388770#issuecomment-2711985420
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's why I added a TODO to my change. I will try ask around the darwin Matrix chat about what the best solution would be.

Sadly I cannot simply just symlink the unwrapped `rstudio` package's `Application` directory as `rstudioWrapper`'s `Application` directory, since the `RStudio.app` directory itself contains the unwrapped binary.
