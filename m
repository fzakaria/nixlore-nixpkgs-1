From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdfarranger: Add macOS support
Date: Sun, 20 Oct 2024 16:37:31 +0000
Message-ID: <349832.c2425108069@nixpkgs.nixlore.dev>
In-Reply-To: <349832@nixpkgs.nixlore.dev>
References: <349832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349832#issuecomment-2425108069
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Thank you so much for your suggestions!

My updated version has such changes:

    1. add myself as maintainer
    2. Use stdenv and gettext, remove pkgs
    3. Use substituteInPlace
    4. Use postPatch
    5. Use optionalString
    6. nixfmt
