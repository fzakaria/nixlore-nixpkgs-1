From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Fri, 27 Dec 2024 19:20:03 +0000
Message-ID: <364133.c2563967985@nixpkgs.nixlore.dev>
In-Reply-To: <364133@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#issuecomment-2563967985
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lucasew Is this what you had in mind?

Almost. You are still using Nix interpolation in the derivation script. Just removing the braces would solve. Basically all the mkDerivation arguments are passed in as bash variables.
