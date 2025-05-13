From: "wcarlsen" <wcarlsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ec2-instance-selector: init at 3.1.1
Date: Tue, 13 May 2025 10:54:43 +0000
Message-ID: <405319.c2876014166@nixpkgs.nixlore.dev>
In-Reply-To: <405319@nixpkgs.nixlore.dev>
References: <405319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405319#issuecomment-2876014166
X-GitHub-Login: wcarlsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm damn this looks to be failing after I added the checks and I'm not able to reproduce this locally when executing the binary. Could it be because the default cache-dir isn't accessible?
