From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: fix pure eval by setting system to null
Date: Mon, 05 May 2025 05:32:12 +0000
Message-ID: <404284.c2849953258@nixpkgs.nixlore.dev>
In-Reply-To: <404284@nixpkgs.nixlore.dev>
References: <404284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404284#issuecomment-2849953258
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#401553 seems similar, fixes *one* of the eval errors but not all of them. This fixes them all and does it in a more proper way I'd say.
