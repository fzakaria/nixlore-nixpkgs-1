From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Mon, 25 Aug 2025 18:39:39 +0000
Message-ID: <326335.c3221344332@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3221344332
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since msbuild is archived upstream, I believe it should be fine to remove. Packages depending on it should have migrated to an alternative solution if they're still maintained, and if they're not, that is also an argument for removing them.

These packages still depend on `msbuild`:

- `eddie`
- `networkminer`
- `spotlight-downloader`
