From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mermaid-cli: 11.4.2 -> 11.4.3
Date: Mon, 16 Jun 2025 13:02:05 +0000
Message-ID: <417220.c2976572555@nixpkgs.nixlore.dev>
In-Reply-To: <417220@nixpkgs.nixlore.dev>
References: <417220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417220#issuecomment-2976572555
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an update script for local use. This helps update hashes. I agree a blank script is not needed if we only consider r-ryantm.

https://github.com/NixOS/nixpkgs/blob/11594d976a8376d16bf9aa3cee3a54404eef05dd/pkgs/README.md?plain=1#L876-L880

However, I'm not sure about the policy for adding scripts. In another PR, a reviewer told another author to omit adding a blank nix-update-script.

The version number has a known problem (see https://github.com/mermaid-js/mermaid-cli/issues/697). So, I did not add `versionCheckHook` in this PR.
