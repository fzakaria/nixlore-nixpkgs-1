From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install asks for experimental flake option even if no flake is used and provides wrong command in the error message
Date: Wed, 12 Mar 2025 13:28:46 +0000
Message-ID: <322473.c2717890466@nixpkgs.nixlore.dev>
In-Reply-To: <322473@nixpkgs.nixlore.dev>
References: <322473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322473#issuecomment-2717890466
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran in the same problem again, fixed it by building a custom iso with the appropiate nix.settings in the live iso. 
problably the fix is to put that option in the iso generation process for the isos generated for the download?
