From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Thu, 16 Oct 2025 14:12:43 +0000
Message-ID: <373790.c3411106517@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-3411106517
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's several directories in the output which of which some might and others certainly belong in `share/`:

- `applications`
- `icons`
- `bubblejail`
- `fish`
- `bash-completion`

i'm guessing the package's build script should  be patched.
