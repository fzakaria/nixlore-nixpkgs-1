From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Thu, 09 Jan 2025 22:04:56 +0000
Message-ID: <372216.c2581330194@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2581330194
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good find. I don't think this is an issue on a default configuration, since it seems file-db is only used when specifying creating a custom dconf profile using the NixOS options.
