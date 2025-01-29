From: "larstvei" <larstvei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: `pandoc server` responds `Could not find data file data/data/abbreviations`
Date: Wed, 29 Jan 2025 08:59:38 +0000
Message-ID: <377637.c2621039455@nixpkgs.nixlore.dev>
In-Reply-To: <377637@nixpkgs.nixlore.dev>
References: <377637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377637#issuecomment-2621039455
X-GitHub-Login: larstvei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is indeed suspicious!

This is the file it is supposed to find: https://github.com/jgm/pandoc/blob/main/data/abbreviations

And it is read through the `readDataFile` defined here: https://github.com/jgm/pandoc/blob/main/src/Text/Pandoc/Data.hs
