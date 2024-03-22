From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd-1.94.2
Date: Fri, 22 Mar 2024 20:07:46 +0000
Message-ID: <298150.c2015826765@nixpkgs.nixlore.dev>
In-Reply-To: <298150@nixpkgs.nixlore.dev>
References: <298150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298150#issuecomment-2015826765
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked for me after `nix-collect-garbage` maybe because of some dirty state from previous attempts.
