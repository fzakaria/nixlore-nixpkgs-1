From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Fri, 07 Jun 2024 14:52:54 +0000
Message-ID: <274554.c2155008201@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2155008201
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We [intentionally](https://github.com/NixOS/nixpkgs/issues/33277#issuecomment-354689755) do not make schemas globally available. You need to run `gsettings` with `XDG_DATA_DIRS` environment variable to set to schema paths you need.
