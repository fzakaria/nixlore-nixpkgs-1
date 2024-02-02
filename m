From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions for running a Synapse server are wrong
Date: Fri, 02 Feb 2024 03:17:29 +0000
Message-ID: <285688.c1922733694@nixpkgs.nixlore.dev>
In-Reply-To: <285688@nixpkgs.nixlore.dev>
References: <285688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285688#issuecomment-1922733694
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper way would be to put this logic in the preStart of matrix-synapse IMHO.
