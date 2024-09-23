From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraqm: 0.10.1 -> 0.10.2
Date: Mon, 23 Sep 2024 02:11:23 +0000
Message-ID: <343842.c2367120241@nixpkgs.nixlore.dev>
In-Reply-To: <343842@nixpkgs.nixlore.dev>
References: <343842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343842#issuecomment-2367120241
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a side note, libraqm was packaged for krita but krita ends up applying a custom patch in their build rule for a feature that they didn't upstream to libraqm https://github.com/HOST-Oman/libraqm/issues/191#issuecomment-1669458484

So libraqm is not used by any other package in nixpkgs at this moment, but in the future it might be used by krita once they upstream the patch
