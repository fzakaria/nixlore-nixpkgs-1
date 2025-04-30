From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_fprint_grosshack: init at 0.3.0
Date: Wed, 30 Apr 2025 15:16:43 +0000
Message-ID: <402506.c2842342614@nixpkgs.nixlore.dev>
In-Reply-To: <402506@nixpkgs.nixlore.dev>
References: <402506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402506#issuecomment-2842342614
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @awwpotato I applied the changes and formatted the file with nixfmt --strict, but ci seems to think otherwise: https://github.com/NixOS/nixpkgs/actions/runs/14747590730/job/41397761393?pr=402506
> 
> The logs apparently refer to a different package. What should I do?

seems like you figured it out, but the files should be formatted with `nixfmt-rfc-style`
