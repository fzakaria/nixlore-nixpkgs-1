From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libiconv-darwin (static)
Date: Mon, 29 Jul 2024 22:37:50 +0000
Message-ID: <320448.c2257127564@nixpkgs.nixlore.dev>
In-Reply-To: <320448@nixpkgs.nixlore.dev>
References: <320448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320448#issuecomment-2257127564
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. That ld64 failure should be fixed by https://github.com/NixOS/nixpkgs/pull/330949.
