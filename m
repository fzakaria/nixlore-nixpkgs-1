From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluemail: Can't launch without `--disable-gpu-sandbox` command line argument
Date: Tue, 03 Jun 2025 06:30:38 +0000
Message-ID: <410999.c2933705773@nixpkgs.nixlore.dev>
In-Reply-To: <410999@nixpkgs.nixlore.dev>
References: <410999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410999#issuecomment-2933705773
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to extract what we need from an rpm (or snap) instead of deb?

Extracting from an RPM is trivial. But the RPM build also looks rather outdated (at least the file timestamps are older than a year).

If you can find a direct download link for the snap I could take a look. (Also, I don't think we have any snap-based packages in nixpkgs yet.)
